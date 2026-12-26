import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/temp_files.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../food/portion_sheet.dart';
import '../quick_match/quick_match.dart';
import 'ai_failure.dart';
import 'analyser.dart';
import 'draft.dart';
import 'photo_prep.dart';

/// Takes or imports a photo, then names the food with AI or with Quick match.
class PhotoScreen extends ConsumerStatefulWidget {
  const PhotoScreen({required this.slot, super.key});

  final MealSlot slot;

  @override
  ConsumerState<PhotoScreen> createState() => _PhotoScreenState();
}

class _PhotoScreenState extends ConsumerState<PhotoScreen> {
  final _note = TextEditingController();
  Uint8List? _photo;
  bool _busy = false;
  Object? _error;
  _Trouble? _trouble;

  /// The provider that is looking at the photo, or null for this phone.
  String? _askedAi;
  List<Food>? _suggestions;

  @override
  void initState() {
    super.initState();
    _recoverLost();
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
    _note.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 2048,
        maxHeight: 2048,
        requestFullMetadata: false,
      );
      if (file != null) await _use(file);
    } on Exception {
      if (mounted) setState(() => _trouble = _Trouble.camera);
    }
  }

  Future<void> _use(XFile file) async {
    setState(() {
      _busy = true;
      _error = null;
      _trouble = null;
    });
    final Uint8List? ready;
    try {
      ready = await preparePhoto(await file.readAsBytes());
    } finally {
      await clearTemporaryFiles();
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _photo = ready ?? _photo;
      _suggestions = null;
      if (ready == null) _trouble = _Trouble.unreadable;
    });
    // Free and private on this phone, so it needs no question.
    if (ready != null && ref.read(activeAiProvider).value == null) {
      _suggestNow();
    }
  }

  void _suggestNow() {
    final quick = ref.read(quickMatchProvider);
    if (quick is QuickMatchReady && _photo != null && !_busy) {
      _suggest(quick.model);
    }
  }

  Future<void> _suggest(File model) async {
    setState(() {
      _busy = true;
      _askedAi = null;
      _error = null;
      _trouble = null;
    });
    List<Food>? found;
    try {
      found = await ref.read(suggestFoodsProvider)(model, _photo!);
    } on QuickMatchException {
      // Reported below.
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _suggestions = found;
      if (found == null) _trouble = _Trouble.quickMatch;
      if (found?.isEmpty ?? false) _trouble = _Trouble.noFood;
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
    final items = await context.push<List<DraftItem>>(
      '/search?slot=${widget.slot.name}',
    );
    if (items != null && items.isNotEmpty && mounted) _review(items);
  }

  void _review(List<DraftItem> items) {
    final empty = MealDraft.empty(ref.read(selectedDayProvider), widget.slot);
    context.pushReplacement(
      '/review',
      extra: MealDraft(
        id: empty.id,
        loggedAt: empty.loggedAt,
        slot: empty.slot,
        photo: _photo,
        items: items,
      ),
    );
  }

  Future<void> _analyse(ActiveAi ai) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _askedAi = ai.name;
      _error = null;
      _trouble = null;
    });
    final note = _note.text.trim();
    try {
      final draft = await ref
          .read(analyserProvider)
          .aiPhoto(
            ai,
            ImageInput(_photo!),
            ref.read(selectedDayProvider),
            widget.slot,
            note: note.isEmpty ? null : note,
          );
      if (!mounted) return;
      if (draft.items.isEmpty) {
        setState(() {
          _busy = false;
          _trouble = _Trouble.noFood;
        });
        return;
      }
      context.pushReplacement('/review', extra: draft);
    } on AiException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e;
        });
        showTop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, ai = ref.watch(activeAiProvider).value;
    final photo = _photo, quick = ref.watch(quickMatchProvider);
    final found = _suggestions ?? const <Food>[];
    ref.listen(quickMatchProvider, (_, now) {
      if (now is QuickMatchReady && ai == null) _suggestNow();
    });
    final camera = _busy ? null : () => _pick(ImageSource.camera);
    final gallery = _busy ? null : () => _pick(ImageSource.gallery);
    final problem = _problemCard(ai, quick);
    return AppPage(
      title: l.photoTitle,
      note: ai == null ? null : l.photoGoesTo(ai.name),
      action: photo == null
          ? _TwoPills(
              FilledButton.icon(
                onPressed: camera,
                icon: const Icon(AppIcons.camera),
                label: Text(l.camera),
              ),
              OutlinedButton.icon(
                onPressed: gallery,
                icon: const Icon(AppIcons.gallery),
                label: Text(l.gallery),
              ),
            )
          : ai != null
          ? FilledButton(
              onPressed: _busy ? null : () => _analyse(ai),
              child: BusyLabel(l.findFoods, busy: _busy),
            )
          : found.isNotEmpty
          ? OutlinedButton.icon(
              onPressed: _search,
              icon: const Icon(AppIcons.search),
              label: Text(l.noneOfThese),
            )
          : FilledButton.icon(
              onPressed: _busy ? null : _search,
              icon: const Icon(AppIcons.search),
              label: Text(l.searchTheFood),
            ),
      children: [
        _Frame(
          photo: photo,
          flat: problem != null || found.isNotEmpty,
          doing: !_busy
              ? null
              : photo == null
              ? l.photoLoading
              : _askedAi != null
              ? l.analysing(_askedAi!)
              : l.quickMatchLooking,
          onCamera: camera,
          onGallery: gallery,
        ),
        if (problem != null)
          Padding(
            padding: const EdgeInsets.only(top: Gap.x13),
            child: problem,
          ),
        if (found.isNotEmpty) ...[
          SectionTitle(l.quickMatchPick, top: Gap.x26),
          for (final (i, f) in found.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: Gap.x7),
              child: Appear(
                index: i,
                child: Semantics(
                  button: true,
                  child: RowTile(title: f.title, onTap: () => _choose(f)),
                ),
              ),
            ),
        ],
        if (photo != null && ai != null) ...[
          const SizedBox(height: Gap.x13),
          TextField(
            controller: _note,
            enabled: !_busy,
            maxLength: 200,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l.noteOptional,
              hintText: l.noteHint,
              counterText: '',
            ),
          ),
          if (quick is QuickMatchReady &&
              found.isEmpty &&
              _error == null &&
              !_busy) ...[
            const SizedBox(height: Gap.x13),
            OutlinedButton.icon(
              onPressed: _suggestNow,
              icon: const Icon(AppIcons.phone),
              label: Text(l.quickMatchUse),
            ),
          ],
        ],
        if (ai == null && found.isEmpty && !_busy) ...[
          SectionTitle(l.photoReaders, top: Gap.x26),
          Semantics(
            button: true,
            child: RowTile(
              icon: AppIcons.sparkle,
              title: l.photoAi,
              note: l.photoAiNote,
              onTap: () => context.push('/ai'),
            ),
          ),
        ],
        // An offer only for people without AI, or when it just failed.
        if (quick is! QuickMatchReady && (ai == null || _error != null))
          Padding(
            padding: EdgeInsets.only(top: ai == null ? Gap.x7 : Gap.x13),
            child: const _QuickMatchRow(),
          ),
      ],
    );
  }

  Widget? _problemCard(ActiveAi? ai, QuickMatchState quick) {
    final l = context.l, search = _searchStep;
    if (_error != null && ai != null) {
      return AiFailure(
        error: _error!,
        provider: ai.name,
        offlineIcon: quick is QuickMatchReady
            ? AppIcons.phone
            : AppIcons.search,
        offlineLabel: quick is QuickMatchReady
            ? l.quickMatchUse
            : l.searchTheFood,
        onOffline: quick is QuickMatchReady ? _suggestNow : _search,
        onRetry: () => _analyse(ai),
      );
    }
    return switch (_trouble) {
      null => null,
      _Trouble.camera => ProblemCard(
        title: l.cameraClosed,
        text: l.cameraFailed,
      ),
      _Trouble.unreadable => ProblemCard(
        title: l.failedOther,
        text: l.photoUnreadable,
      ),
      _Trouble.noFood => ProblemCard(
        title: l.noFoodTitle,
        text: l.noFoodInPhoto,
        // Without AI the main button already searches.
        steps: [if (ai != null) search],
      ),
      _Trouble.quickMatch => ProblemCard(
        title: l.failedOther,
        text: l.quickMatchBroken,
        steps: [if (ai != null) search],
      ),
    };
  }

  WayOut get _searchStep =>
      (icon: AppIcons.search, label: context.l.searchTheFood, onTap: _search);
}

enum _Trouble { camera, unreadable, noFood, quickMatch }

/// The best one first where a thumb is: right, or on top when they stack.
class _TwoPills extends StatelessWidget {
  const _TwoPills(this.first, this.second);

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) => context.largeText
      ? Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.x7,
          children: [first, second],
        )
      : Row(
          spacing: Gap.x9,
          children: [
            Expanded(child: second),
            Expanded(child: first),
          ],
        );
}

/// The photo in a thin border, or a plate that shows how to take one. While
/// the food is being found, a line moves over it and a tag says who looks.
class _Frame extends StatelessWidget {
  const _Frame({
    required this.photo,
    required this.flat,
    required this.doing,
    required this.onCamera,
    required this.onGallery,
  });

  final Uint8List? photo;

  /// Lower, so that what is below can be seen at once.
  final bool flat;
  final String? doing;
  final VoidCallback? onCamera;
  final VoidCallback? onGallery;

  @override
  Widget build(BuildContext context) {
    final l = context.l, photo = this.photo;
    if (photo == null) {
      return Semantics(
        button: true,
        child: PaperCard(
          padding: const EdgeInsets.all(Gap.x18),
          onTap: onCamera,
          child: Column(
            children: [
              const _Plate(),
              const SizedBox(height: Gap.x18),
              Text(
                doing ?? l.photoTipTitle,
                textAlign: TextAlign.center,
                style: context.text.headlineSmall,
              ),
              const SizedBox(height: Gap.x4),
              Text(
                l.photoTips,
                textAlign: TextAlign.center,
                style: context.text.bodyMedium?.copyWith(color: Hue.ash),
              ),
            ],
          ),
        ),
      );
    }
    final width = math.min(600, MediaQuery.sizeOf(context).width);
    final tall = MediaQuery.sizeOf(context).height > 700;
    return AnimatedContainer(
      duration: Motion.of(context, Motion.move),
      curve: Motion.curve,
      height:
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
                child: Image.memory(
                  photo,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                ),
              ),
            ),
          ),
          if (doing != null) ...[
            const _ScanLine(),
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(Gap.x13),
                child: Semantics(
                  liveRegion: true,
                  child: Tag(doing!, icon: AppIcons.search),
                ),
              ),
            ),
          ] else
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(Gap.x9),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: Gap.x4,
                  children: [
                    CircleButton(
                      icon: AppIcons.gallery,
                      label: l.otherPhoto,
                      color: Hue.white,
                      onTap: onGallery,
                    ),
                    CircleButton(
                      icon: AppIcons.camera,
                      label: l.newPhoto,
                      color: Hue.white,
                      onTap: onCamera,
                    ),
                  ],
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

/// A plate from above between the corners of a viewfinder. It shows how to
/// take the photo without a word.
class _Plate extends StatelessWidget {
  const _Plate();

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      height: MediaQuery.sizeOf(context).height > 700 ? 190 : 149,
      child: const AspectRatio(
        aspectRatio: 4 / 3,
        child: CustomPaint(painter: _PlatePainter()),
      ),
    ),
  );
}

class _PlatePainter extends CustomPainter {
  const _PlatePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = Hue.carbon
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final c = size.center(Offset.zero), r = size.height * 0.42;
    void disc(Offset at, double radius, Color fill) {
      canvas
        ..drawCircle(at, radius, Paint()..color = fill)
        ..drawCircle(at, radius, line);
    }

    disc(c, r, Hue.white);
    disc(c, r * 0.9, Hue.bone);
    disc(c + Offset(-r * 0.4, -r * 0.36), r * 0.29, Hue.pink);
    disc(c + Offset(r * 0.36, -r * 0.4), r * 0.29, Hue.yellow);
    disc(c + Offset(r * 0.46, r * 0.28), r * 0.29, Hue.blue);
    disc(c + Offset(-r * 0.29, r * 0.36), r * 0.37, Hue.white);

    final corner = Paint()
      ..color = Hue.carbon
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 3;
    final box = (Offset.zero & size).deflate(2);
    const arm = Gap.x26;
    final bend = Radii.card.topLeft;
    for (final (p, x, y) in [
      (box.topLeft, 1.0, 1.0),
      (box.topRight, -1.0, 1.0),
      (box.bottomRight, -1.0, -1.0),
      (box.bottomLeft, 1.0, -1.0),
    ]) {
      canvas.drawPath(
        Path()
          ..moveTo(p.dx, p.dy + arm * y)
          ..lineTo(p.dx, p.dy + bend.y * y)
          ..arcToPoint(
            Offset(p.dx + bend.x * x, p.dy),
            radius: bend,
            clockwise: x == y,
          )
          ..lineTo(p.dx + arm * x, p.dy),
        corner,
      );
    }
  }

  @override
  bool shouldRepaint(_PlatePainter old) => false;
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
    return Semantics(
      button: true,
      child: RowTile(
        icon: AppIcons.phone,
        title: l.quickMatch,
        note: s is QuickMatchAbsent && s.failed
            ? l.quickMatchFailed
            : l.quickMatchNote(mb),
        trailing: const Icon(AppIcons.download, size: 21),
        onTap: () async {
          if (await confirm(
            context,
            title: l.quickMatchAskTitle(mb),
            body: l.quickMatchAskBody,
            action: l.download,
          )) {
            await model.download();
          }
        },
      ),
    );
  }
}
