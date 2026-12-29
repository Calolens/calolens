import 'dart:async';
import 'dart:isolate';
import 'dart:math' as math;

import 'package:ai_core/ai_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_zxing/scanner.dart' as zxing;
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/ai_log.dart';
import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/temp_files.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../food/barcode.dart';
import '../food/custom_food_screen.dart';
import '../food/portion_sheet.dart';
import '../log/ai_failure.dart';
import '../log/draft.dart';
import 'label_reader.dart';
import 'label_text.dart';
import 'scan_mark.dart';
import 'table_sight.dart';
import 'text_finder.dart';

const _formats = {
  zxing.BarcodeFormat.ean13,
  zxing.BarcodeFormat.ean8,
  zxing.BarcodeFormat.upcA,
  zxing.BarcodeFormat.upcE,
};

/// The pictures the page reads, apart from it so that tests can bring theirs.
class PacketCamera {
  const PacketCamera();

  bool isOpen(zxing.ScannerController scanner) =>
      scanner.value.status == zxing.ScannerStatus.running;

  /// What the camera sees now, or null before its first picture.
  Future<Pixels?> look(zxing.ScannerController scanner) async {
    final image = await scanner.lastFrameImage();
    return image == null ? null : pixelsOfImage(image);
  }

  /// The barcode on a photo.
  Future<String?> barcodeOn(Pixels photo) async {
    final found = await const zxing.BarcodeReader(formats: _formats).readPixels(
      zxing.PixelBuffer(
        photo.rgba,
        width: photo.width,
        height: photo.height,
        layout: zxing.PixelLayout.rgba,
      ),
    );
    return found?.text;
  }
}

final packetCameraProvider = Provider<PacketCamera>(
  (_) => const PacketCamera(),
);

/// What is wrong with a table or a photo.
enum _Trouble { unclear, noTable, unreadable, gallery }

/// What the page waits for, apart from the camera.
enum _Work { lookingUp, photo, asking }

/// Reads barcodes and nutrition tables as soon as it opens.
///
/// It logs: pops with a list of one [DraftItem]. With [fill] it only fills in
/// a form: pops with a [FoodSeed].
class ScanScreen extends ConsumerStatefulWidget {
  const ScanScreen({required this.slot, super.key, this.fill = false});

  final MealSlot slot;
  final bool fill;

  @override
  ConsumerState<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends ConsumerState<ScanScreen> {
  final _code = TextEditingController();
  final _field = FocusNode();
  final _scanner = zxing.ScannerController(
    formats: _formats,
    // Clear of the tag at the bottom.
    scanWindow: const zxing.ScanWindow.centered(
      width: 0.7,
      aspectRatio: 1.25,
      alignment: Alignment(0, -0.4),
    ),
  );
  late final PacketCamera _camera;
  late final LabelReader _reader;
  _Work? _work;
  LookupException? _problem;

  /// The product of the last barcode, kept when its amount was not chosen.
  Food? _found;

  /// The barcode that was looked up last.
  String? _seen;

  /// How many times in a row this barcode, the camera and the provider failed.
  int _tries = 0, _cameraTries = 1, _askTries = 0;

  /// The table is wanted although the barcode is known.
  bool _tableWanted = false;

  /// The last pictures with a table, and how many since had none.
  final _looks = <LabelLook>[];
  int _empty = 0;

  /// Where the table is on the video, and how much of it was read. The last
  /// whole look at it stays below the next one.
  final _progress = ValueNotifier<TableProgress?>(null);
  TableSight? _lastSight;

  /// How many pictures in a row showed no table, and how many one without
  /// numbers that could be read.
  int _gone = 0, _blurred = 0;
  Timer? _next;
  bool _looking = false;

  /// How many pictures in a row could not be read at all.
  int _failed = 0;

  /// Counts up when what was seen so far stops to matter.
  int _round = 0;

  /// A photo from the gallery, until something else is scanned.
  Pixels? _photo;
  _Trouble? _trouble;
  Object? _askError;

  /// A table that was read, and whose form was left without saving.
  FoodSeed? _ready;

  static const _most = 6;

  bool get _busy => _work != null;

  /// Whether a table is worth looking for now.
  bool get _wantsTable =>
      !_busy &&
      _ready == null &&
      _trouble == null &&
      _askError == null &&
      (_found == null || _tableWanted) &&
      (ModalRoute.isCurrentOf(context) ?? true) &&
      !(_field.hasFocus && _code.text.isNotEmpty);

  @override
  void initState() {
    super.initState();
    _camera = ref.read(packetCameraProvider);
    _reader = ref.read(labelReaderProvider);
    _scanner.addListener(_cameraChanged);
    _cameraChanged();
  }

  @override
  void dispose() {
    _next?.cancel();
    _progress.dispose();
    _scanner.removeListener(_cameraChanged);
    _code.dispose();
    _field.dispose();
    _scanner.dispose();
    super.dispose();
  }

  // ---- The table, live ----

  void _cameraChanged() {
    if (_camera.isOpen(_scanner)) _lookSoon();
  }

  void _lookSoon() {
    if (_looking || (_next?.isActive ?? false)) return;
    // Long without a table, it looks less often and spares the battery.
    final wait = _empty > 40 ? 1500 : 250;
    _next = Timer(Duration(milliseconds: wait), _look);
  }

  Future<void> _look() async {
    if (!mounted || !_camera.isOpen(_scanner)) return;
    if (!_wantsTable) return _lookSoon();
    _looking = true;
    final round = _round;
    LabelLook? look;
    var saw = false;
    try {
      final seen = await _camera.look(_scanner);
      if (seen != null) {
        look = await _reader.readLabel(
          seen,
          onSeen: (s) {
            if (!mounted || round != _round || !_wantsTable) return;
            saw = true;
            _show(s);
          },
        );
      }
      _failed = 0;
    } on Object {
      _failed++;
    }
    _looking = false;
    if (!mounted) return;
    // Barcodes still work, and the card offers the other ways.
    if (_failed > 2 && round == _round && _wantsTable) {
      _failed = 0;
      _tell(_Trouble.unclear);
    }
    if (look != null && round == _round && _wantsTable) {
      _gone = saw ? 0 : _gone + 1;
      await _weigh(look);
    }
    if (mounted) _lookSoon();
  }

  void _show(TableSight sight) {
    final first = _progress.value == null;
    _progress.value = TableProgress(
      sight,
      before: _lastSight,
      looks: _lastSight == null ? 0 : _looks.length,
    );
    // The tag says so too.
    if (first) setState(() {});
  }

  void _hideTable() {
    _lastSight = null;
    _progress.value = null;
  }

  /// Decides whether what was seen so far is enough.
  Future<void> _weigh(LabelLook look) async {
    // One number alone can be anything on a packet.
    if (look.reading.values.length < 2) {
      _empty++;
      setState(() {
        if (_empty > 1) {
          _looks.clear();
          _lastSight = null;
        }
        // One bad picture does not send the border away.
        if (_gone > 1) _hideTable();
      });
      _blurred = _gone == 0 ? _blurred + 1 : 0;
      if (_blurred >= _most) _tell(_Trouble.unclear);
      return;
    }
    setState(() {
      _empty = _blurred = 0;
      _looks.add(look);
      _lastSight = _progress.value?.now;
    });
    final all = _together();
    final enough =
        look.reading.isClear && look.reading.doubts.isEmpty ||
        _looks.length > 1 && all.isClear ||
        _looks.length > 2 && all.missing.isEmpty;
    if (enough) return _tableRead(all);
    if (_looks.length < _most) return;
    if (all.isTable) return _tableRead(all);
    Feel.stop();
    setState(() {
      _trouble = _Trouble.unclear;
      _hideTable();
    });
    showTop(context);
  }

  LabelReading _together() =>
      LabelReading.together([for (final l in _looks) l.reading]);

  /// The picture that shows the table best.
  LabelLook? get _best => _looks.isEmpty
      ? null
      : _looks.reduce((a, b) => b.reading.worth > a.reading.worth ? b : a);

  void _forgetTable() {
    _round++;
    _looks.clear();
    _hideTable();
    _empty = _gone = _blurred = 0;
    _trouble = null;
    _askError = null;
    _askTries = 0;
    _ready = null;
  }

  Future<void> _tableRead(
    LabelReading reading, {
    String? name,
    String? brand,
  }) async {
    final table = _best?.table ?? _photo;
    final picture = table == null ? null : await pictureOf(table);
    if (!mounted) return;
    setState(() => _work = null);
    if (leftPage(this)) return;
    Feel.found();
    await _open(
      _seed(label: reading, tablePhoto: picture, name: name, brand: brand),
    );
  }

  /// A new food, kept under the barcode when one was scanned.
  FoodSeed _seed({
    LabelReading? label,
    Uint8List? tablePhoto,
    String? name,
    String? brand,
  }) {
    final code = _seen == _code.text ? _seen : null;
    return FoodSeed(
      id: code == null || !isBarcode(code) ? null : labelFoodId(code),
      name: _found?.name ?? _problem?.name ?? name,
      brand: _found?.brand ?? brand,
      label: label,
      tablePhoto: tablePhoto,
      onLate: widget.fill ? null : (f) => _saved(f, code),
    );
  }

  Future<void> _open(FoodSeed seed) async {
    if (widget.fill) return context.pop(seed);
    final code = _seen;
    setState(() => _ready = seed.label == null ? null : seed);
    final f = await context.push<Food>('/food/new', extra: seed);
    if (mounted) _hideTable();
    if (f != null) await _saved(f, code);
  }

  /// The page may show another barcode by the time the food is saved.
  Future<void> _saved(Food f, String? code) async {
    if (!mounted) return;
    setState(() {
      if (_seen != code) return;
      _forgetTable();
      _tableWanted = false;
      _found = f;
      _problem = null;
    });
    await _portion(f);
  }

  // ---- The barcode ----

  /// The scanner tells of a code again once it was out of the picture for a
  /// second.
  void _detected(zxing.BarcodeCapture capture) {
    final code = capture.barcode.text;
    // Nothing new while its answer is on the page, or while another number is
    // being typed.
    final known =
        code == _seen &&
        (_code.text == code || _field.hasFocus && _code.text.isNotEmpty);
    if (_busy || known || !(ModalRoute.isCurrentOf(context) ?? true)) return;
    Feel.found();
    _code.text = code;
    _photo = null;
    _find();
  }

  Future<void> _find() async {
    final code = _code.text;
    if (!isBarcode(code)) {
      // The keyboard stays, to correct it.
      _field.requestFocus();
      return setState(() {
        _problem = const LookupException(LookupProblem.invalid);
        _found = null;
      });
    }
    // Not the scope, which would bring the keyboard back after the sheet.
    _field.unfocus();
    if (code != _seen) _tries = 0;
    setState(() {
      _work = _Work.lookingUp;
      _problem = null;
      _found = null;
      _seen = code;
      _tableWanted = false;
      _forgetTable();
    });
    unawaited(_scanner.pause());
    Food? food;
    LookupException? problem;
    try {
      food = await ref.read(productLookupProvider).find(code);
    } on LookupException catch (e) {
      problem = e;
    } on Object {
      problem = const LookupException(LookupProblem.unavailable);
    }
    if (!mounted || leftPage(this)) return;
    // Not found is no failure here: the table comes next.
    if (problem != null && !_goesOn(problem.problem)) Feel.stop();
    setState(() {
      _work = null;
      _found = food;
      _problem = problem;
      _tries = problem == null ? 0 : _tries + 1;
    });
    try {
      food == null ? showTop(context) : await _use(food);
    } finally {
      // Ready for the next product without a tap.
      if (mounted) unawaited(_scanner.resume());
    }
  }

  static bool _goesOn(LookupProblem p) =>
      p == LookupProblem.notFound || p == LookupProblem.incomplete;

  /// A product that was found is logged, or fills in the form.
  Future<void> _use(Food food) async {
    if (!widget.fill) return _portion(food);
    context.pop(
      FoodSeed(
        id: labelFoodId(_seen!),
        name: food.name,
        brand: food.brand,
        per100g: food.per100g,
        weight: food.servings.firstOrNull?.grams,
      ),
    );
  }

  Future<void> _portion(Food food) async {
    final l = context.l;
    final r = await showPortionSheet(
      context,
      food,
      action: l.addTo(l.slot(widget.slot).toLowerCase()),
      saves: true,
    );
    if (r != null && mounted) {
      context.pop([DraftItem.pick(food, r.$1, Origin.barcode, fat: r.$2)]);
    }
  }

  Future<void> _turnOn() async {
    await ref
        .read(settingsProvider.notifier)
        .change((s) => s.copyWith(barcodeLookup: true));
    _tries = 0;
    if (mounted) await _find();
  }

  Future<void> _reopenCamera() async {
    await _scanner.start();
    if (!mounted) return;
    final failed = _scanner.value.status == zxing.ScannerStatus.error;
    setState(() => _cameraTries = failed ? _cameraTries + 1 : 1);
  }

  void _readInstead() {
    final photo = _photo;
    setState(() {
      _forgetTable();
      _tableWanted = true;
    });
    if (photo != null) unawaited(_readPhoto(photo));
  }

  // ---- A photo ----

  Future<void> _gallery() async {
    _field.unfocus();
    final Uint8List bytes;
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        requestFullMetadata: false,
      );
      if (file == null) return;
      bytes = await takePhoto(file);
    } on Object {
      return _tell(_Trouble.gallery);
    }
    if (!mounted) return;
    setState(() {
      _work = _Work.photo;
      _forgetTable();
      _problem = null;
      _found = null;
      _seen = null;
      _tableWanted = false;
      _code.clear();
    });
    final photo = _photo = await pixelsOf(bytes);
    if (!mounted) return;
    if (photo == null) return _tell(_Trouble.unreadable);
    String? code;
    try {
      code = await _camera.barcodeOn(photo);
    } on Object {
      // The table may still be there.
    }
    if (!mounted) return;
    if (code != null && isBarcode(code)) {
      _code.text = code;
      await _find();
      if (!mounted || _found != null) return;
    }
    await _readPhoto(photo);
  }

  Future<void> _readPhoto(Pixels photo) async {
    setState(() => _work = _Work.photo);
    LabelLook? look;
    try {
      look = await _reader.readLabel(photo);
    } on Object {
      // Told as a table that is hard to read.
    }
    if (!mounted || leftPage(this)) return;
    _looks.clear();
    if (look != null && look.reading.values.length > 1) _looks.add(look);
    if (look?.reading.isTable ?? false) {
      return _tableRead(look!.reading);
    }
    // Only a barcode was on it, and its card says what comes next.
    if (_looks.isEmpty && _problem != null) {
      return setState(() => _work = null);
    }
    _tell(_looks.isEmpty ? _Trouble.noTable : _Trouble.unclear);
  }

  void _tell(_Trouble trouble) {
    if (!mounted) return;
    Feel.stop();
    setState(() {
      _work = null;
      _trouble = trouble;
      _hideTable();
    });
    showTop(context);
  }

  // ---- The provider ----

  /// Sends the table to [ai]. Only ever after a tap.
  Future<void> _ask(ActiveAi ai) async {
    setState(() {
      _work = _Work.asking;
      _askError = null;
    });
    try {
      final photo = _best?.table ?? _photo ?? await _camera.look(_scanner);
      if (photo == null) throw const AiException(AiErrorKind.notFood);
      final jpeg = await _jpeg(photo);
      final (r, _) = await ref
          .read(aiLogProvider)
          .run(
            ai.provider.id,
            'label',
            () => ai.provider.copyLabel(ImageInput(jpeg)),
          );
      if (!mounted || leftPage(this)) return;
      final label = r.value;
      var reading = readingOf(label);
      if (_looks.isNotEmpty) reading = reading.against(_together());
      if (_looks.isEmpty) _photo ??= photo;
      await _tableRead(reading, name: label.product, brand: label.brand);
    } on Object catch (e) {
      if (!mounted) return;
      Feel.stop();
      setState(() {
        _work = null;
        if (AiException.from(e).kind == AiErrorKind.notFood) {
          _trouble = _Trouble.noTable;
          _looks.clear();
        } else {
          _askError = e;
          _askTries++;
        }
      });
      showTop(context);
    }
  }

  void _lookAgain() => setState(() {
    _photo = null;
    _forgetTable();
  });

  // ---- The page ----

  @override
  Widget build(BuildContext context) {
    final l = context.l, problem = _problem?.problem;
    // Kept as long as the page.
    ref.watch(labelReaderProvider);
    final ai = ref.watch(jobAiProvider(AiJob.photo)).value;
    final size = MediaQuery.sizeOf(context);
    final online = ref.watch(settingsProvider.select((s) => s.barcodeLookup));
    final low =
        size.height < 700 ||
        size.width > 500 ||
        MediaQuery.viewInsetsOf(context).bottom > 0;
    // Lower when there is something to read below it and nothing to aim at.
    final told =
        _found != null && !_tableWanted ||
        _trouble != null ||
        _askError != null ||
        _ready != null;
    return AppPage(
      title: l.scanTitle,
      children: [
        ValueListenableBuilder(
          valueListenable: _scanner,
          builder: (context, state, _) {
            final closed = state.status == zxing.ScannerStatus.error;
            final card = _card(ai, closed ? state.error : null);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Kept while it is closed, so that it opens by itself when
                // the camera was allowed in the phone's settings.
                Offstage(
                  offstage: closed,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: Gap.x13),
                    child: AnimatedContainer(
                      duration: Motion.of(context, Motion.move),
                      curve: Motion.curve,
                      height: told || low
                          ? 190
                          : context.largeText
                          ? 250
                          : math.min(400, size.height * 0.45),
                      clipBehavior: Clip.antiAlias,
                      decoration: const BoxDecoration(
                        color: Hue.white,
                        borderRadius: Radii.card,
                      ),
                      foregroundDecoration: const BoxDecoration(
                        borderRadius: Radii.card,
                        border: Border.fromBorderSide(hairline),
                      ),
                      child: ScanVideo(
                        controller: _scanner,
                        onDetect: _detected,
                        doing: _doing(ai),
                        progress: _progress,
                      ),
                    ),
                  ),
                ),
                if (closed && _busy)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Gap.x13),
                    child: _Waiting(_doing(ai)),
                  )
                else if (card != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Gap.x13),
                    child: card,
                  ),
              ],
            );
          },
        ),
        _numberField(),
        if (problem == LookupProblem.invalid)
          Padding(
            padding: const EdgeInsets.fromLTRB(Gap.x18, Gap.x9, Gap.x18, 0),
            child: Semantics(
              liveRegion: true,
              child: SignedLine(AppIcons.warning, l.barcodeInvalid),
            ),
          ),
        const SizedBox(height: Gap.x13),
        Center(
          child: OutlinedButton(
            style: smallPill,
            onPressed: _busy ? null : _gallery,
            child: PillLabel(AppIcons.gallery, l.gallery),
          ),
        ),
        const SizedBox(height: Gap.x18),
        Text(
          online ? l.scanPrivacy : l.photoStays,
          textAlign: TextAlign.center,
          style: context.text.bodySmall,
        ),
      ],
    );
  }

  String _doing(ActiveAi? ai) {
    final l = context.l;
    return switch (_work) {
      _Work.lookingUp => l.lookingUp,
      _Work.photo => l.scanReadingPhoto,
      _Work.asking => l.scanAsking(ai?.name ?? ''),
      null
          when (_looks.isNotEmpty || _progress.value != null) &&
              _trouble == null &&
              _ready == null =>
        l.scanReading,
      null when _tableWanted || _problem != null => l.scanPointTable,
      null => l.scanPoint,
    };
  }

  /// One card at a time, the latest answer first.
  Widget? _card(ActiveAi? ai, zxing.ScannerException? camera) {
    final l = context.l;
    if (_busy) return null;
    if (_askError case final error?) {
      return AiFailure(
        error: error,
        provider: ai?.name ?? '',
        tries: _askTries,
        onSettled: () => mounted ? setState(() => _askError = null) : null,
        instead: _type,
        onRetry: ai == null ? null : () => unawaited(_ask(ai)),
      );
    }
    if (_ready case final ready?) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Gap.x9,
        children: [
          RowTile(
            icon: AppIcons.check,
            title: ready.name ?? l.scanTableRead,
            note: l.scanTableOpen,
            onTap: () => unawaited(_open(ready)),
          ),
          _pill(AppIcons.repeat, l.scanAgain, _lookAgain),
        ],
      );
    }
    if (_trouble case final trouble?) return _troubleCard(trouble, ai);
    if (_found case final found? when !_tableWanted) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Gap.x9,
        children: [
          RowTile(
            icon: AppIcons.check,
            title: found.title,
            note: l.barcodeFoundNote,
            onTap: () => unawaited(_use(found)),
          ),
          _pill(AppIcons.table, l.scanReadTable, _readInstead),
        ],
      );
    }
    final problem = _problem?.problem;
    if (problem != null && problem != LookupProblem.invalid) {
      return _problemCard(problem, camera);
    }
    return camera == null ? null : _cameraCard(camera);
  }

  Widget _pill(IconData icon, String label, VoidCallback onTap) =>
      OutlinedButton(
        style: smallPill,
        onPressed: onTap,
        child: PillLabel(icon, label),
      );

  /// The form, with what was read so far.
  WayOut get _type => (
    icon: AppIcons.edit,
    label: context.l.scanType,
    onTap: () {
      final reading = _looks.isEmpty ? null : _together();
      unawaited(reading == null ? _open(_seed()) : _tableRead(reading));
    },
  );

  Widget _troubleCard(_Trouble trouble, ActiveAi? ai) {
    final l = context.l;
    final again = (
      icon: _photo == null ? AppIcons.repeat : AppIcons.gallery,
      label: l.tryAgain,
      onTap: _photo == null ? _lookAgain : () => unawaited(_gallery()),
    );
    final table = trouble == _Trouble.unclear || trouble == _Trouble.noTable;
    final missing = _looks.isEmpty ? const <LabelField>[] : _together().missing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x9,
      children: [
        ProblemCard(
          title: switch (trouble) {
            _Trouble.unclear => l.scanUnclear,
            _Trouble.noTable => l.scanNoTable,
            _Trouble.unreadable => l.failedOther,
            _Trouble.gallery => l.galleryClosed,
          },
          text: switch (trouble) {
            _Trouble.unclear => [
              if (missing.isNotEmpty)
                l.scanMissing(
                  [for (final f in missing) l.labelField(f)].join(', '),
                ),
              l.scanUnclearTip,
            ].join(' '),
            _Trouble.noTable => l.scanNoTableTip,
            _Trouble.unreadable => l.photoUnreadable,
            _Trouble.gallery => l.galleryFailed,
          },
          steps: [
            again,
            if (table) _type,
            if (table && ai != null)
              (
                icon: AppIcons.sparkle,
                label: l.scanReadWith(ai.name),
                onTap: () => unawaited(_ask(ai)),
              ),
          ],
        ),
        if (table && ai != null)
          Text(
            l.photoGoesTo(ai.name),
            textAlign: TextAlign.center,
            style: context.text.bodySmall,
          ),
      ],
    );
  }

  WayOut _cameraStep() => (
    icon: AppIcons.camera,
    label: context.l.tryAgain,
    onTap: () => unawaited(_reopenCamera()),
  );

  Widget _cameraCard(zxing.ScannerException error) {
    final l = context.l;
    final denied = error is zxing.CameraPermissionException;
    return ProblemCard(
      title: denied ? l.noCamera : l.cameraClosed,
      text: l.again(_cameraTries, denied ? l.scannerDenied : l.scannerFailed),
      steps: [if (denied) phoneSettingsStep(context), _cameraStep(), _type],
    );
  }

  Widget _problemCard(LookupProblem problem, zxing.ScannerException? camera) {
    final l = context.l;
    final again = (
      icon: AppIcons.repeat,
      label: l.tryAgain,
      onTap: () => unawaited(_find()),
    );
    String orTable(String text) => '$text ${l.scanTableOffline}';
    return switch (problem) {
      LookupProblem.offline => ProblemCard(
        icon: AppIcons.offline,
        title: l.failedNetwork,
        text: orTable(l.again(_tries, l.barcodeOffline)),
        steps: [again, _type],
      ),
      LookupProblem.unavailable || LookupProblem.busy => ProblemCard(
        title: l.failedOther,
        text: orTable(l.again(_tries, l.barcodeUnavailable)),
        steps: [again, _type],
      ),
      LookupProblem.off => ProblemCard(
        icon: AppIcons.lock,
        title: l.barcodeOffTitle,
        text: orTable(l.barcodeOff),
        steps: [
          (
            icon: AppIcons.globe,
            label: l.barcodeTurnOn,
            onTap: () => unawaited(_turnOn()),
          ),
          _type,
        ],
      ),
      _ => ProblemCard(
        color: Hue.info,
        icon: AppIcons.table,
        title: l.scanNowTable,
        text: problem == LookupProblem.incomplete
            ? l.scanNoValues
            : l.scanNotFound,
        steps: [if (camera != null) _cameraStep(), _type],
      ),
    };
  }

  Widget _numberField() {
    final l = context.l;
    // A whole barcode has to fit beside the button.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.35,
      child: TextField(
        controller: _code,
        focusNode: _field,
        readOnly: _busy,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.search,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        maxLength: 14,
        decoration: InputDecoration(
          // Long in some languages, and there is only one line.
          label: FittedBox(fit: BoxFit.scaleDown, child: Text(l.scanNumber)),
          hint: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(l.barcodeDigits),
          ),
          counterText: '',
          suffixIcon: _busy
              ? const Padding(
                  padding: EdgeInsets.all(Gap.x18),
                  child: SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : Padding(
                  padding: const EdgeInsetsDirectional.only(end: Gap.x7),
                  child: CircleButton(
                    icon: AppIcons.search,
                    label: l.lookUp,
                    filled: _code.text.isNotEmpty,
                    bare: true,
                    onTap: _code.text.isEmpty ? null : _find,
                  ),
                ),
        ),
        onChanged: (_) => setState(() {
          _problem = null;
          _found = null;
          _tries = 0;
          _tableWanted = false;
          // It shows another packet.
          _photo = null;
        }),
        onEditingComplete: () =>
            _code.text.isEmpty ? _field.unfocus() : _find(),
      ),
    );
  }
}

// Apart from the page, which cannot be sent to another isolate.
Future<Uint8List> _jpeg(Pixels photo) => Isolate.run(() => _jpegOf(photo));

/// A new picture of only the pixels, so nothing else can come along.
Uint8List _jpegOf(Pixels photo) {
  final whole = img.Image.fromBytes(
    width: photo.width,
    height: photo.height,
    bytes: photo.rgba.buffer,
    bytesOffset: photo.rgba.offsetInBytes,
    numChannels: 4,
  );
  const most = 1600;
  final small = math.max(whole.width, whole.height) <= most
      ? whole
      : whole.width > whole.height
      ? img.copyResize(
          whole,
          width: most,
          interpolation: img.Interpolation.average,
        )
      : img.copyResize(
          whole,
          height: most,
          interpolation: img.Interpolation.average,
        );
  return img.encodeJpg(small.convert(numChannels: 3), quality: 85);
}

/// The live camera, with a tag that says what it is doing.
class ScanVideo extends StatelessWidget {
  const ScanVideo({
    required this.controller,
    required this.onDetect,
    required this.doing,
    required this.progress,
    super.key,
  });

  final zxing.ScannerController controller;
  final void Function(zxing.BarcodeCapture) onDetect;
  final String doing;
  final ValueListenable<TableProgress?> progress;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return zxing.BarcodeScanner(
      controller: controller,
      // It draws no glass here, and would measure frames to decide on it.
      theme: const zxing.ScannerTheme(blur: false, scrimBlur: false),
      onDetect: onDetect,
      overlayBuilder: (_, layout) => IgnorePointer(
        child: ScanMark(
          progress: progress,
          video: layout.previewRect,
          code: layout.barcodes.firstOrNull?.corners,
        ),
      ),
      placeholderBuilder: (_) => Center(child: _Says(l.cameraStarting)),
      // The page shows a card in its place.
      errorBuilder: (_, _) => const SizedBox.shrink(),
      foregroundBuilder: (_, layout) => layout.previewRect == null
          ? const SizedBox.shrink()
          : Stack(
              children: [
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(Gap.x26),
                    child: Semantics(liveRegion: true, child: _Says(doing)),
                  ),
                ),
                if (layout.state.torch != zxing.TorchState.unavailable)
                  Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: Padding(
                      padding: const EdgeInsets.all(Gap.x18),
                      child: CircleButton(
                        icon: AppIcons.idea,
                        label: layout.state.torch == zxing.TorchState.on
                            ? l.lightOff
                            : l.lightOn,
                        color: layout.state.torch == zxing.TorchState.on
                            ? Hue.yellow
                            : Hue.white,
                        onTap: () => unawaited(controller.toggleTorch()),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

class _Says extends StatelessWidget {
  const _Says(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      Tag(text, icon: AppIcons.barcode, outlined: true);
}

/// What the page is doing while there is no camera to write it on.
class _Waiting extends StatelessWidget {
  const _Waiting(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => PaperCard(
    child: Semantics(
      liveRegion: true,
      child: Row(
        spacing: Gap.x13,
        children: [
          const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          Expanded(child: Text(text, style: context.text.bodyMedium)),
        ],
      ),
    ),
  );
}
