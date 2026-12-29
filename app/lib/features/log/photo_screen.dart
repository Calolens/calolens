import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:ai_core/ai_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/signs.dart';
import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/temp_files.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../../widgets/closing_ring.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/two_pills.dart';
import '../food/portion_sheet.dart';
import '../food/search_screen.dart';
import '../pictures/food_sign.dart';
import '../quick_match/quick_match.dart';
import 'ai_failure.dart';
import 'analyser.dart';
import 'camera_hint.dart';
import 'draft.dart';
import 'meal_camera.dart';
import 'photo_prep.dart';
import '../../widgets/pill_label.dart';

/// What people often want to add to a photo. The provider gets it in English,
/// whatever the language of the app.
enum PhotoNote {
  homeMade('Home-made'),
  restaurant('From a restaurant'),
  littleOil('Cooked with little oil'),
  noSugar('No sugar added');

  const PhotoNote(this.english);

  final String english;

  String label(AppLocalizations l) => switch (this) {
    homeMade => l.noteHomeMade,
    restaurant => l.noteRestaurant,
    littleOil => l.noteLittleOil,
    noSugar => l.noteNoSugar,
  };

  /// A meal is one or the other.
  PhotoNote? get instead => switch (this) {
    homeMade => restaurant,
    restaurant => homeMade,
    _ => null,
  };
}

/// Takes or imports a photo, then names the food with AI or with Quick match.
///
/// The camera is open from the start. Once there is a photo, a ring closes and
/// the photo goes to the provider, unless a hand stops it.
class PhotoScreen extends ConsumerStatefulWidget {
  const PhotoScreen({required this.slot, super.key});

  final MealSlot slot;

  @override
  ConsumerState<PhotoScreen> createState() => _PhotoScreenState();
}

/// What the page is waiting for.
enum _Work { preparing, asking, matching }

enum _Trouble {
  cameraDenied,
  camera,
  gallery,
  unreadable,
  noFood,
  noMatch,
  quickMatch,
}

/// The photo and its note as they were left, for undo.
typedef _Left = ({
  Uint8List photo,
  String note,
  Set<PhotoNote> notes,
  Set<String> sentTo,
});

class _PhotoScreenState extends ConsumerState<PhotoScreen>
    with SingleTickerProviderStateMixin {
  final _note = TextEditingController();
  final _noteField = FocusNode();
  Set<PhotoNote> _notes = const {};

  /// The words are being typed.
  bool _writes = false;

  /// Closes before the photo goes out by itself. It takes its time also with
  /// less motion, because it is a wait and no decoration.
  late final _ring = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
    animationBehavior: AnimationBehavior.preserve,
  )..addStatusListener(_ringClosed);

  /// The live camera, null while it is closed.
  MealCamera? _camera;
  bool _live = false, _shooting = false, _lamp = false, _hasLamp = true;

  /// Counts up when the camera is opened or closed, so that a slow answer of
  /// an earlier one changes nothing.
  int _cameraTurn = 0;
  final _judge = HintJudge();

  /// The last brightness, and for how many looks it still counts.
  double? _light;
  int _lightRests = 0;
  Hold? _hold;

  /// The last time the phone was not lying flat.
  int _turns = 0;
  Timer? _looks;
  late final AppLifecycleListener _app;

  /// Keeps the note and its keyboard when the main button comes or goes.
  final _page = GlobalKey();
  Uint8List? _photo;

  /// The photo as it came, shown until it is ready, and its quarter turns.
  Uint8List? _raw;
  int _rawTurns = 0;
  bool _picking = false;
  _Work? _work;
  Object? _error;
  _Trouble? _trouble;
  List<Food>? _suggestions;

  /// The provider that was asked about this photo.
  Set<String> _sentTo = const {};

  /// What failed last, and how many times in a row.
  Object? _failing;
  int _tries = 0;

  /// The photo became a meal.
  bool _settled = false;
  bool _restored = false;

  bool get _busy => _work != null;

  @override
  void initState() {
    super.initState();
    _app = AppLifecycleListener(
      onHide: () {
        _stopRing();
        if (_camera != null) unawaited(_closeCamera());
      },
      onShow: _wantCamera,
    );
    _recoverLost();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_restored) return;
    _restored = true;
    final extra = GoRouterState.of(context).extra;
    if (extra is XFile) {
      // Shared by another app.
      _work = _Work.preparing;
      WidgetsBinding.instance.addPostFrameCallback((_) => _use(extra).ignore());
      return;
    }
    if (extra case final _Left left) {
      _photo = left.photo;
      _note.text = left.note;
      _notes = left.notes;
      _writes = left.note.isNotEmpty;
      _sentTo = left.sentTo;
      if (ref.read(jobAiProvider(AiJob.photo)).value == null) _suggestNow();
    }
    _wantCamera();
  }

  /// Android may close the app while the camera is open.
  Future<void> _recoverLost() async {
    try {
      final lost = await ImagePicker().retrieveLostData();
      final file = lost.files?.firstOrNull;
      if (file != null) await _use(file);
    } on Object {
      // Nothing to recover on this platform.
    }
  }

  @override
  void dispose() {
    _app.dispose();
    _looks?.cancel();
    unawaited(_camera?.close());
    _ring.dispose();
    _noteField.dispose();
    _note.dispose();
    super.dispose();
  }

  // ---- The live camera ----

  /// Opens the camera whenever the page has no photo to show.
  void _wantCamera() {
    if (_photo != null || _camera != null || _busy || _settled) return;
    // A card says what is wrong, and has the way back to the camera.
    if (_trouble != null || _picking) return;
    unawaited(_openCamera());
  }

  Future<void> _openCamera() async {
    final turn = ++_cameraTurn;
    final camera = _camera = ref.read(mealCameraProvider)();
    _hasLamp = true;
    _lamp = false;
    _light = null;
    _lightRests = 0;
    try {
      await camera.open();
    } on CameraFailure catch (e) {
      if (!mounted || turn != _cameraTurn) return;
      _camera = null;
      return _tell(
        e == CameraFailure.denied ? _Trouble.cameraDenied : _Trouble.camera,
        ImageSource.camera,
      );
    }
    if (!mounted || turn != _cameraTurn) return camera.close();
    setState(() {
      _live = true;
      _failing = null;
    });
    _lookSoon();
  }

  /// Asks the motion sensor for three readings, and lets it rest again. A
  /// phone may send many more than the app wants, and on a slow one they would
  /// hold up the touches.
  Future<void> _feel() async {
    final done = Completer<void>();
    void stop() => done.isCompleted ? null : done.complete();
    Hold? held;
    var left = 3;
    final readings = ref
        .read(holdProvider)()
        .listen(
          (h) {
            if (left == 0) return;
            held = h.after(held);
            if (--left == 0) stop();
          },
          // A phone without the sensor gets no advice about the angle.
          onError: (_) => stop(),
          onDone: stop,
          cancelOnError: true,
        );
    final limit = Timer(const Duration(milliseconds: 500), stop);
    await done.future;
    limit.cancel();
    unawaited(readings.cancel());
    _hold = held;
    _turns = held?.turns ?? _turns;
  }

  void _lookSoon() {
    _looks?.cancel();
    _looks = Timer(const Duration(milliseconds: 600), _look);
  }

  Future<void> _look() async {
    final camera = _camera, turn = _cameraTurn;
    if (camera == null || _shooting) return;
    // The angle is free. Each look at the light sets the camera up again.
    if (_lightRests > 0) {
      _lightRests--;
    } else {
      _lightRests = 4;
      try {
        _light = await camera.light();
      } on Object {
        // The angle still helps.
        _light = null;
      }
    }
    if (!mounted || turn != _cameraTurn || _shooting) return;
    await _feel();
    if (!mounted || turn != _cameraTurn || _shooting) return;
    final before = _judge.now;
    if (_judge.look(light: _light, tilt: _hold?.tilt) != before) {
      setState(() {});
    }
    _lookSoon();
  }

  Future<void> _closeCamera() async {
    _cameraTurn++;
    _looks?.cancel();
    final camera = _camera;
    _camera = null;
    if (mounted) {
      setState(() {
        _live = false;
        _lamp = false;
      });
    }
    await camera?.close();
  }

  Future<void> _shoot() async {
    final camera = _camera;
    if (camera == null || !_live || _shooting || _picking) return;
    Feel.press();
    setState(() => _shooting = true);
    final felt = _feel();
    XFile? file;
    try {
      file = await camera.shoot();
    } on Object {
      // Told below.
    }
    await felt;
    if (!mounted) return clearTemporaryFiles();
    _shooting = false;
    unawaited(_closeCamera());
    if (file == null) return _tell(_Trouble.camera, ImageSource.camera);
    await _use(file, turns: _turns);
  }

  Future<void> _switchLamp() async {
    Feel.select();
    final on = !_lamp;
    setState(() => _lamp = on);
    // Soon, but not before the camera is used to it.
    _lightRests = math.min(_lightRests, 1);
    final works = await _camera?.lamp(on: on) ?? false;
    if (!mounted || works) return;
    setState(() => _lamp = _hasLamp = false);
  }

  void _backToCamera() {
    setState(_clearProblems);
    _wantCamera();
  }

  /// Back to the camera. Nothing was sent, so nothing is asked.
  void _takeBack() {
    _stopRing();
    setState(() {
      _photo = null;
      _suggestions = null;
      _notes = const {};
      _writes = false;
      _note.clear();
      _clearProblems();
    });
    _wantCamera();
  }

  // ---- The ring ----

  /// Lets the photo go out by itself, but only while someone can see it.
  void _startRing() {
    if (!mounted || _photo == null || _busy || _writes) return;
    if (ref.read(jobAiProvider(AiJob.photo)).value == null) return;
    if (MediaQuery.accessibleNavigationOf(context)) return;
    // Large text takes longer to read.
    _ring.duration = Duration(seconds: context.largeText ? 6 : 3);
    _ring.forward(from: 0);
    setState(() {});
  }

  void _stopRing() {
    if (!_ring.isAnimating) return;
    _ring.reset();
    if (mounted) setState(() {});
  }

  void _ringClosed(AnimationStatus status) {
    if (status != AnimationStatus.completed) return;
    final ai = ref.read(jobAiProvider(AiJob.photo)).value;
    if (ai == null || !(ModalRoute.isCurrentOf(context) ?? true)) {
      _ring.reset();
      return setState(() {});
    }
    unawaited(_analyse(ai));
  }

  void _tapNote(PhotoNote n) {
    Feel.select();
    setState(() {
      _notes = _notes.contains(n)
          ? ({..._notes}..remove(n))
          : ({..._notes, n}..remove(n.instead));
      _clearProblems();
      _failing = null;
    });
    // More time to add another one.
    if (_ring.isAnimating) _startRing();
  }

  void _write() {
    Feel.select();
    _stopRing();
    setState(() => _writes = true);
    _noteField.requestFocus();
  }

  /// Leaving never asks. The way back is in the message.
  void _leave() {
    final photo = _photo;
    if (_settled || photo == null) return;
    final router = GoRouter.of(context), l = context.l;
    final page = '/photo?slot=${widget.slot.name}';
    final _Left left = (
      photo: photo,
      note: _note.text,
      notes: _notes,
      sentTo: _sentTo,
    );
    // This page is on its way out, maybe in the middle of a build.
    final navigator = Navigator.of(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!navigator.mounted) return;
      showMessage(
        navigator.context,
        l.mealNotSaved,
        action: MessageAction(
          label: l.undo,
          onPressed: () => router.push(page, extra: left),
        ),
      );
    });
  }

  void _clearProblems() {
    _error = null;
    _trouble = null;
  }

  void _count(Object? action) {
    _tries = action != null && action == _failing ? _tries + 1 : 1;
    _failing = action;
  }

  Future<void> _pick(ImageSource source) async {
    if (_picking) return;
    _picking = true;
    _stopRing();
    setState(_clearProblems);
    // The phone's own camera page needs the camera for itself.
    await _closeCamera();
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 2048,
        maxHeight: 2048,
        requestFullMetadata: false,
      );
      if (file != null) await _use(file);
    } on Object catch (e) {
      _tell(
        source == ImageSource.gallery
            ? _Trouble.gallery
            : e is PlatformException && e.code == 'camera_access_denied'
            ? _Trouble.cameraDenied
            : _Trouble.camera,
        source,
      );
    } finally {
      _picking = false;
      if (mounted) _wantCamera();
    }
  }

  /// Counts the failures of an [action] that can be tried again.
  void _tell(_Trouble trouble, [Object? action]) {
    if (!mounted) return;
    Feel.stop();
    setState(() {
      _count(action);
      _work = null;
      _trouble = trouble;
    });
    showTop(context);
  }

  Future<void> _use(XFile file, {int turns = 0}) async {
    if (!mounted) return clearTemporaryFiles();
    setState(() {
      _work = _Work.preparing;
      _clearProblems();
    });
    Uint8List? ready;
    try {
      final raw = await file.readAsBytes();
      if (mounted) {
        setState(() {
          _raw = raw;
          _rawTurns = turns;
        });
      }
      ready = await preparePhoto(raw, turns: turns);
    } on Object {
      // Told below.
    } finally {
      await clearTemporaryFiles();
    }
    _raw = null;
    if (ready == null) return _tell(_Trouble.unreadable);
    if (!mounted) return;
    setState(() {
      _work = null;
      _photo = ready;
      _suggestions = null;
      _sentTo = const {};
      _failing = null;
    });
    // Free and private on this phone, so it needs no question.
    if (ref.read(jobAiProvider(AiJob.photo)).value == null) {
      _suggestNow();
    } else {
      _startRing();
    }
  }

  void _suggestNow() {
    _stopRing();
    final quick = ref.read(quickMatchProvider);
    if (quick is QuickMatchReady && _photo != null && !_busy) {
      _suggest(quick.model);
    }
  }

  Future<void> _suggest(File model) async {
    setState(() {
      _work = _Work.matching;
      _clearProblems();
    });
    final List<Food> found;
    try {
      found = await ref.read(suggestFoodsProvider)(model, _photo!);
    } on Object {
      return _tell(_Trouble.quickMatch, _Work.matching);
    }
    if (found.isEmpty) return _tell(_Trouble.noMatch);
    if (!mounted) return;
    Feel.found();
    setState(() {
      _work = null;
      _suggestions = found;
    });
    showTop(context);
  }

  Future<void> _choose(Food food) async {
    final r = await showPortionSheet(context, food);
    if (r == null || !mounted) return;
    _review([DraftItem.pick(food, r.$1, Origin.quickMatch, fat: r.$2)]);
  }

  /// The way on when nothing can read the photo. The photo stays with the meal.
  Future<void> _search() async {
    void use(List<DraftItem> items) {
      if (mounted) _review(items);
    }

    final items = await context.push<List<DraftItem>>(
      '/search?slot=${widget.slot.name}',
      extra: SearchSeed(onLate: use),
    );
    if (items != null && items.isNotEmpty) use(items);
  }

  void _review(List<DraftItem> items) {
    final empty = MealDraft.empty(ref.read(selectedDayProvider), widget.slot);
    _settled = true;
    context.pushReplacement(
      '/review',
      extra: MealDraft(
        id: empty.id,
        loggedAt: empty.loggedAt,
        slot: empty.slot,
        photo: _photo,
        sentTo: _sentTo,
        items: items,
      ),
    );
  }

  Future<void> _analyse(ActiveAi ai) async {
    // Not the scope, which would bring the keyboard back later.
    FocusManager.instance.primaryFocus?.unfocus();
    if (_busy) return;
    _ring.reset();
    setState(() {
      _work = _Work.asking;
      _sentTo = {..._sentTo, ai.name};
      _suggestions = null;
      _clearProblems();
    });
    final note = [
      for (final n in PhotoNote.values)
        if (_notes.contains(n)) n.english,
      if (_note.text.trim().isNotEmpty) _note.text.trim(),
    ].join('. ');
    try {
      final draft = await ref
          .read(analyserProvider)
          .aiPhoto(
            ai,
            await ref.read(jobAiProvider(AiJob.photoDecision).future),
            ImageInput(_photo!),
            ref.read(selectedDayProvider),
            widget.slot,
            note: note.isEmpty ? null : note,
          );
      if (!mounted || leftPage(this)) return;
      if (draft.items.isEmpty) return _tell(_Trouble.noFood);
      _settled = true;
      Feel.found();
      context.pushReplacement(
        '/review',
        extra: draft.copyWith(sentTo: {..._sentTo, ...draft.sentTo}),
      );
    } on Object catch (e) {
      if (mounted) {
        Feel.stop();
        setState(() {
          _work = null;
          _error = e;
          _count(_Work.asking);
        });
        showTop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, ai = ref.watch(jobAiProvider(AiJob.photo)).value;
    final judge = ref.watch(jobAiProvider(AiJob.photoDecision)).value;
    final again = ref.watch(agreeAgainProvider(AiJob.photo));
    final photo = _photo ?? _raw, quick = ref.watch(quickMatchProvider);
    final found = _suggestions ?? const <Food>[];
    ref.listen(quickMatchProvider, (_, now) {
      if (now is QuickMatchReady && ai == null) _suggestNow();
    });
    final camera = _busy ? null : _backToCamera;
    final gallery = _busy || _shooting
        ? null
        : () => _pick(ImageSource.gallery);
    final steps = _steps(ai, quick, found);
    final problem = _problemCard(ai, quick, steps);
    final takePhoto = FilledButton(
      onPressed: camera,
      child: PillLabel(AppIcons.camera, l.camera),
    );
    final choosePhoto = OutlinedButton(
      onPressed: gallery,
      child: PillLabel(AppIcons.gallery, l.gallery),
    );
    final live = photo == null && problem == null;
    final rings = _ring.isAnimating;
    final notes = photo != null && ai != null && found.isEmpty
        ? _Notes(
            chosen: _notes,
            writes: _writes,
            onTap: _busy ? null : _tapNote,
            onWrite: _busy ? null : _write,
          )
        : null;
    // On a phone held sideways the notes would be out of sight below.
    final beside =
        notes != null &&
        problem == null &&
        !context.largeText &&
        MediaQuery.sizeOf(context).height < 480;
    return PopScope(
      onPopInvokedWithResult: (didPop, _) => didPop ? _leave() : null,
      child: AppPage(
        title: l.photoTitle,
        note: found.isNotEmpty
            ? null
            : ai != null
            ? _work == _Work.matching
                  ? l.photoStays
                  : l.photoGoesTo(l.names({ai.name, ?judge?.name}))
            : quick is QuickMatchReady && (photo == null || _busy)
            ? l.photoStays
            : photo == null && again != null
            ? l.agreeAgain(again.name)
            : null,
        action: photo == null
            ? problem != null
                  ? switch (_trouble) {
                      // The card already offers the one that failed.
                      _Trouble.cameraDenied || _Trouble.camera => choosePhoto,
                      _Trouble.gallery => OutlinedButton(
                        onPressed: camera,
                        child: PillLabel(AppIcons.camera, l.camera),
                      ),
                      _ => TwoPills(takePhoto, choosePhoto),
                    }
                  : _CameraButtons(
                      onGallery: gallery,
                      onShoot: _live && !_shooting && !_busy ? _shoot : null,
                      onLamp: _live && _hasLamp && !_shooting
                          ? _switchLamp
                          : null,
                      lamp: _lamp,
                    )
            : found.isNotEmpty
            ? OutlinedButton(
                onPressed: _busy ? null : _search,
                child: PillLabel(AppIcons.search, l.noneOfThese),
              )
            : _error != null || steps.isNotEmpty
            ? null
            : ai != null
            ? FilledButton(
                onPressed: _busy ? null : () => _analyse(ai),
                child: rings
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: context.wide ? Gap.x13 : Gap.x7,
                        children: [
                          ClosingRing(_ring),
                          Flexible(child: Text(l.findFoods)),
                        ],
                      )
                    : BusyLabel(l.findFoods, busy: _busy),
              )
            : FilledButton(
                onPressed: _busy ? null : _search,
                child: PillLabel(AppIcons.search, l.searchTheFood),
              ),
        body: live
            ? _liveBody(l)
            : NotificationListener<ScrollStartNotification>(
                // Who looks further down is not done yet.
                onNotification: (n) {
                  if (n.dragDetails != null) _stopRing();
                  return false;
                },
                child: PageBody(
                  key: _page,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: Gap.x13,
                      children: [
                        if (photo != null)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: Gap.x13,
                            children: [
                              Expanded(
                                flex: 2,
                                child: _Frame(
                                  photo: photo,
                                  turns: _photo == null ? _rawTurns : 0,
                                  // The notes must be in sight while the ring
                                  // closes.
                                  flat:
                                      beside ||
                                      problem != null ||
                                      found.isNotEmpty ||
                                      (ai != null && !context.wide),
                                  share: beside ? 0.55 : 1,
                                  doing: switch (_work) {
                                    null => null,
                                    _Work.preparing => l.photoLoading,
                                    _Work.asking => l.analysing(ai?.name ?? ''),
                                    _Work.matching => l.quickMatchLooking,
                                  },
                                  onTakeBack: _takeBack,
                                ),
                              ),
                              if (beside) Expanded(flex: 3, child: notes),
                            ],
                          ),
                        ?problem,
                      ],
                    ),
                    if (found.isNotEmpty) ...[
                      SectionTitle(l.quickMatchPick, top: Gap.x26),
                      for (final (i, f) in found.indexed)
                        Padding(
                          padding: const EdgeInsets.only(bottom: Gap.x7),
                          child: Appear(
                            index: i,
                            child: RowTile(
                              leading: context.wide
                                  ? FoodSign(id: f.id, name: f.name)
                                  : null,
                              title: l.food(f),
                              onTap: () => _choose(f),
                            ),
                          ),
                        ),
                      if (ai != null)
                        Padding(
                          padding: const EdgeInsets.only(top: Gap.x13),
                          child: OutlinedButton(
                            onPressed: _busy ? null : () => _analyse(ai),
                            child: PillLabel(
                              vendorSign(ai.setup.vendor),
                              l.photoAsk(ai.name),
                            ),
                          ),
                        ),
                    ] else if (notes != null) ...[
                      if (!beside) ...[const SizedBox(height: Gap.x13), notes],
                      if (_writes)
                        Padding(
                          padding: const EdgeInsets.only(top: Gap.x13),
                          child: TextField(
                            controller: _note,
                            focusNode: _noteField,
                            readOnly: _busy,
                            minLines: 1,
                            maxLines: 3,
                            maxLength: 200,
                            textInputAction: TextInputAction.done,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: InputDecoration(
                              labelText: l.noteOptional,
                              hintText: l.noteHint,
                              hintMaxLines: 3,
                              counterText: '',
                            ),
                            onChanged: (_) => setState(() {
                              _clearProblems();
                              _failing = null;
                            }),
                          ),
                        ),
                      if (quick is QuickMatchReady &&
                          problem == null &&
                          !_busy) ...[
                        const SizedBox(height: Gap.x13),
                        OutlinedButton(
                          onPressed: _suggestNow,
                          child: PillLabel(AppIcons.phone, l.quickMatchUse),
                        ),
                      ],
                    ],
                    if (ai == null && found.isEmpty && !_busy) ...[
                      SectionTitle(l.photoReaders, top: Gap.x26),
                      if (photo == null && quick is QuickMatchReady)
                        Padding(
                          padding: const EdgeInsets.only(bottom: Gap.x7),
                          child: RowTile(
                            icon: AppIcons.phone,
                            title: l.quickMatch,
                            note: l.quickMatchOn,
                            trailing: const PlusMark(Mark.check),
                          ),
                        ),
                      RowTile(
                        icon: AppIcons.sparkle,
                        title: l.photoAi,
                        note: again == null
                            ? l.photoAiNote
                            : l.agreeAgain(again.name),
                        onTap: () => context.push(again?.path ?? '/engine'),
                      ),
                    ],
                    // An offer only for people without AI, or when it just failed.
                    if (quick is! QuickMatchReady &&
                        (ai == null || _error != null))
                      Padding(
                        padding: EdgeInsets.only(
                          top: ai == null ? Gap.x7 : Gap.x13,
                        ),
                        child: const _QuickMatchRow(),
                      ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _liveBody(AppLocalizations l) => SafeArea(
    top: false,
    bottom: false,
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Gap.page,
            Gap.x7,
            Gap.page,
            Gap.x13,
          ),
          child: CameraCard(
            video: _live ? _camera?.view() : null,
            hint: _judge.now,
            blink: _shooting,
          ),
        ),
      ),
    ),
  );

  /// The ways out of a trouble, best first. Empty when the main button is the
  /// way on.
  List<WayOut> _steps(ActiveAi? ai, QuickMatchState quick, List<Food> found) {
    final l = context.l;
    final search = (
      icon: AppIcons.search,
      label: l.searchTheFood,
      onTap: () => unawaited(_search()),
    );
    WayOut again(IconData icon, ImageSource source) =>
        (icon: icon, label: l.tryAgain, onTap: () => unawaited(_pick(source)));
    final cameraAgain = (
      icon: AppIcons.camera,
      label: l.tryAgain,
      onTap: _backToCamera,
    );
    // What the main button would do with the photo that is still here.
    final goOn = _photo == null || found.isNotEmpty
        ? null
        : ai == null
        ? search
        : (
            icon: AppIcons.sparkle,
            label: l.findFoods,
            onTap: () => unawaited(_analyse(ai)),
          );
    return switch (_trouble) {
      null || _Trouble.unreadable => const [],
      _Trouble.cameraDenied => [
        phoneSettingsStep(context, _backToCamera),
        cameraAgain,
        ?goOn,
      ],
      _Trouble.camera => [
        cameraAgain,
        (
          icon: AppIcons.phone,
          label: l.phoneCamera,
          onTap: () => unawaited(_pick(ImageSource.camera)),
        ),
        ?goOn,
      ],
      _Trouble.gallery => [again(AppIcons.gallery, ImageSource.gallery), ?goOn],
      _ when ai == null => const [],
      _Trouble.noFood => [
        search,
        if (quick is QuickMatchReady)
          (icon: AppIcons.phone, label: l.quickMatchUse, onTap: _suggestNow),
      ],
      _Trouble.noMatch || _Trouble.quickMatch => [search, ?goOn],
    };
  }

  Widget? _problemCard(
    ActiveAi? ai,
    QuickMatchState quick,
    List<WayOut> steps,
  ) {
    final l = context.l;
    if (_error case final error?) {
      return AiFailure(
        error: error,
        provider: ai?.name ?? '',
        tries: _tries,
        onSettled: () => mounted ? setState(_clearProblems) : null,
        instead: quick is QuickMatchReady
            ? (icon: AppIcons.phone, label: l.quickMatchUse, onTap: _suggestNow)
            : (
                icon: AppIcons.search,
                label: l.searchTheFood,
                onTap: () => unawaited(_search()),
              ),
        onRetry: ai == null ? null : () => _analyse(ai),
      );
    }
    final (title, text) = switch (_trouble) {
      null => (null, ''),
      _Trouble.cameraDenied => (l.noCamera, l.cameraDenied),
      _Trouble.camera => (l.cameraClosed, l.cameraFailed),
      _Trouble.gallery => (l.galleryClosed, l.galleryFailed),
      _Trouble.unreadable => (l.failedOther, l.photoUnreadable),
      _Trouble.noFood || _Trouble.noMatch => (l.noFoodTitle, l.noFoodInPhoto),
      _Trouble.quickMatch => (l.failedOther, l.quickMatchBroken),
    };
    return title == null
        ? null
        : ProblemCard(title: title, text: l.again(_tries, text), steps: steps);
  }
}

/// The photo in a thin border. While the food is being found, a line moves
/// over it and a tag says who looks.
class _Frame extends StatelessWidget {
  const _Frame({
    required this.photo,
    required this.turns,
    required this.flat,
    required this.share,
    required this.doing,
    required this.onTakeBack,
  });

  final Uint8List photo;

  /// Quarter turns clockwise that it still needs.
  final int turns;

  /// Lower, so that what is below can be seen at once.
  final bool flat;

  /// The part of its usual height, when it shares the row.
  final double share;
  final String? doing;
  final VoidCallback onTakeBack;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final width = math.min(600, MediaQuery.sizeOf(context).width);
    final tall = MediaQuery.sizeOf(context).height > 700;
    return AnimatedContainer(
      duration: Motion.of(context, Motion.move),
      curve: Motion.curve,
      height:
          share *
          (width - 2 * Gap.page) /
          (flat
              ? 2
              : tall && width < 600
              ? 1
              : 4 / 3),
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        color: Hue.white,
        borderRadius: Radii.card,
      ),
      foregroundDecoration: const BoxDecoration(
        borderRadius: Radii.card,
        border: Border.fromBorderSide(hairline),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedSwitcher(
            duration: Motion.of(context, Motion.move),
            child: Semantics(
              key: ValueKey(photo),
              label: l.mealPhoto,
              image: true,
              child: SizedBox.expand(
                child: RotatedBox(
                  quarterTurns: turns,
                  child: Image.memory(
                    photo,
                    fit: BoxFit.cover,
                    gaplessPlayback: true,
                    // Its own card tells of a file that is no photo.
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                ),
              ),
            ),
          ),
          if (doing != null) ...[
            const _ScanLine(),
            Align(
              alignment: AlignmentDirectional.bottomStart,
              child: Padding(
                padding: const EdgeInsets.all(Gap.x13),
                child: Semantics(
                  liveRegion: true,
                  child: Tag(doing!, icon: AppIcons.search, outlined: true),
                ),
              ),
            ),
          ] else
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: Padding(
                padding: const EdgeInsets.all(Gap.x9),
                child: CircleButton(
                  icon: AppIcons.close,
                  label: l.newPhoto,
                  color: Hue.white,
                  onTap: onTakeBack,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// A flat white line that goes down and up over the photo.
class _ScanLine extends StatefulWidget {
  const _ScanLine();

  @override
  State<_ScanLine> createState() => _ScanLineState();
}

class _ScanLineState extends State<_ScanLine>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );
  late final _at = _c
      .drive(CurveTween(curve: Curves.easeInOut))
      .drive(
        AlignmentTween(begin: Alignment.topCenter, end: Alignment.bottomCenter),
      );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.disableAnimationsOf(context)
        ? _c.stop()
        : _c.repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MediaQuery.disableAnimationsOf(context)
      ? const SizedBox.shrink()
      : AlignTransition(
          alignment: _at,
          child: Container(
            height: 7,
            decoration: const BoxDecoration(
              color: Hue.white,
              border: Border.symmetric(horizontal: hairline),
            ),
          ),
        );
}

/// The gallery, the shutter and the light, in reach of a thumb.
class _CameraButtons extends StatelessWidget {
  const _CameraButtons({
    required this.onGallery,
    required this.onShoot,
    required this.onLamp,
    required this.lamp,
  });

  final VoidCallback? onGallery, onShoot, onLamp;
  final bool lamp;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        CircleButton(
          icon: AppIcons.gallery,
          label: l.gallery,
          size: Gap.x53,
          onTap: onGallery,
        ),
        Shutter(onTap: onShoot),
        MergeSemantics(
          child: Semantics(
            toggled: lamp,
            child: CircleButton(
              icon: AppIcons.idea,
              label: l.lamp,
              size: Gap.x53,
              color: lamp ? Hue.yellow : null,
              onTap: onLamp,
            ),
          ),
        ),
      ],
    );
  }
}

/// What is often worth adding, one tap each.
class _Notes extends StatelessWidget {
  const _Notes({
    required this.chosen,
    required this.writes,
    required this.onTap,
    required this.onWrite,
  });

  final Set<PhotoNote> chosen;
  final bool writes;
  final void Function(PhotoNote)? onTap;
  final VoidCallback? onWrite;

  @override
  Widget build(BuildContext context) {
    final l = context.l, tap = onTap;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x9,
      children: [
        Text(l.noteAsk, style: context.text.titleMedium),
        Wrap(
          spacing: Gap.x7,
          runSpacing: Gap.x7,
          children: [
            for (final n in PhotoNote.values)
              FilterChip(
                label: Text(n.label(l)),
                selected: chosen.contains(n),
                onSelected: tap == null ? null : (_) => tap(n),
              ),
            if (!writes)
              ActionChip(
                avatar: const Icon(AppIcons.edit, size: 18),
                label: Text(l.noteWrite),
                onPressed: onWrite,
              ),
          ],
        ),
      ],
    );
  }
}

/// Offers Quick match, and shows its download here.
class _QuickMatchRow extends ConsumerWidget {
  const _QuickMatchRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, s = ref.watch(quickMatchProvider);
    final model = ref.read(quickMatchProvider.notifier);
    final mb = (quickMatchBytes / 1e6).round();
    if (s is QuickMatchLoading) {
      return Material(
        color: Hue.bone,
        borderRadius: Radii.card,
        child: Padding(
          padding: const EdgeInsets.all(Gap.x18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Gap.x9,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l.quickMatch, style: context.text.titleMedium),
                        Text(
                          l.downloaded((s.progress * 100).round(), mb),
                          style: context.text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  CircleButton(
                    icon: AppIcons.close,
                    label: l.cancel,
                    onTap: model.cancel,
                  ),
                ],
              ),
              Bar(value: s.progress),
            ],
          ),
        ),
      );
    }
    return RowTile(
      icon: AppIcons.phone,
      title: l.quickMatch,
      note: s is QuickMatchAbsent && s.failed
          ? quickMatchProblem(l, s)
          : l.quickMatchNote(mb),
      trailing: const Icon(AppIcons.download, size: 21),
      onTap: () async {
        // Going on with a download was agreed to before.
        final goOn =
            s is QuickMatchAbsent &&
            (s.problem == DownloadProblem.stopped ||
                s.problem == DownloadProblem.full);
        if (goOn ||
            await confirm(
              context,
              title: l.quickMatchAskTitle(mb),
              body: l.quickMatchAskBody,
              action: l.download,
            )) {
          await model.download();
        }
      },
    );
  }
}
