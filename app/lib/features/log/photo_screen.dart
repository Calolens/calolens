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

import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/signs.dart';
import '../../core/state.dart';
import '../../core/temp_files.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/finder.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/two_pills.dart';
import '../food/portion_sheet.dart';
import '../food/search_screen.dart';
import '../pictures/food_sign.dart';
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
typedef _Left = ({Uint8List photo, String note, Set<String> sentTo});

class _PhotoScreenState extends ConsumerState<PhotoScreen> {
  final _note = TextEditingController();

  /// Keeps the note and its keyboard when the main button comes or goes.
  final _page = GlobalKey();
  Uint8List? _photo;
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
    _recoverLost();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_restored) return;
    _restored = true;
    if (GoRouterState.of(context).extra case final _Left left) {
      _photo = left.photo;
      _note.text = left.note;
      _sentTo = left.sentTo;
      if (ref.read(jobAiProvider(AiJob.photo)).value == null) _suggestNow();
    }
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

  /// Leaving never asks. The way back is in the message.
  void _leave() {
    final photo = _photo;
    if (_settled || photo == null) return;
    final router = GoRouter.of(context), l = context.l;
    final page = '/photo?slot=${widget.slot.name}';
    final _Left left = (photo: photo, note: _note.text, sentTo: _sentTo);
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
    setState(_clearProblems);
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

  Future<void> _use(XFile file) async {
    if (!mounted) return clearTemporaryFiles();
    setState(() {
      _work = _Work.preparing;
      _clearProblems();
    });
    Uint8List? ready;
    try {
      ready = await preparePhoto(await file.readAsBytes());
    } on Object {
      // Told below.
    } finally {
      await clearTemporaryFiles();
    }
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
    if (ref.read(jobAiProvider(AiJob.photo)).value == null) _suggestNow();
  }

  void _suggestNow() {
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
    setState(() {
      _work = _Work.asking;
      _sentTo = {..._sentTo, ai.name};
      _suggestions = null;
      _clearProblems();
    });
    final note = _note.text.trim();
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
      context.pushReplacement('/review', extra: draft);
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
    final photo = _photo, quick = ref.watch(quickMatchProvider);
    final found = _suggestions ?? const <Food>[];
    ref.listen(quickMatchProvider, (_, now) {
      if (now is QuickMatchReady && ai == null) _suggestNow();
    });
    final camera = _busy ? null : () => _pick(ImageSource.camera);
    final gallery = _busy ? null : () => _pick(ImageSource.gallery);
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
    return PopScope(
      onPopInvokedWithResult: (didPop, _) => didPop ? _leave() : null,
      child: AppPage(
        title: l.photoTitle,
        actions: [
          if (ref.watch(hasPhotosProvider).value ?? false)
            CircleButton(
              icon: AppIcons.gallery,
              label: l.photosTitle,
              onTap: _busy ? null : () => context.push('/photos'),
            ),
        ],
        note: found.isNotEmpty
            ? null
            : ai != null
            ? _work == _Work.matching
                  ? l.photoStays
                  : l.photoGoesTo(l.names({ai.name, ?judge?.name}))
            : quick is QuickMatchReady && (photo == null || _busy)
            ? l.photoStays
            : null,
        action: photo == null
            ? switch (_trouble) {
                // The card already offers the one that failed.
                _Trouble.cameraDenied || _Trouble.camera => choosePhoto,
                _Trouble.gallery => OutlinedButton(
                  onPressed: camera,
                  child: PillLabel(AppIcons.camera, l.camera),
                ),
                _ => TwoPills(takePhoto, choosePhoto),
              }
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
                child: BusyLabel(l.findFoods, busy: _busy),
              )
            : FilledButton(
                onPressed: _busy ? null : _search,
                child: PillLabel(AppIcons.search, l.searchTheFood),
              ),
        body: PageBody(
          key: _page,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Gap.x13,
              children: [
                if (photo != null || problem == null)
                  _Frame(
                    photo: photo,
                    flat: problem != null || found.isNotEmpty,
                    doing: switch (_work) {
                      null => null,
                      _Work.preparing => l.photoLoading,
                      _Work.asking => l.analysing(ai?.name ?? ''),
                      _Work.matching => l.quickMatchLooking,
                    },
                    onCamera: camera,
                    onGallery: gallery,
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
            ] else if (photo != null && ai != null) ...[
              const SizedBox(height: Gap.x13),
              TextField(
                controller: _note,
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
              if (quick is QuickMatchReady && problem == null && !_busy) ...[
                const SizedBox(height: Gap.x13),
                OutlinedButton(
                  onPressed: _suggestNow,
                  child: PillLabel(AppIcons.phone, l.quickMatchUse),
                ),
              ],
            ],
            if (ai == null && (photo == null || found.isEmpty && !_busy)) ...[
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
                note: again == null ? l.photoAiNote : l.agreeAgain(again.name),
                onTap: () => context.push(again?.path ?? '/engine'),
              ),
            ],
            // An offer only for people without AI, or when it just failed.
            if (quick is! QuickMatchReady && (ai == null || _error != null))
              Padding(
                padding: EdgeInsets.only(top: ai == null ? Gap.x7 : Gap.x13),
                child: const _QuickMatchRow(),
              ),
          ],
        ),
      ),
    );
  }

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
        phoneSettingsStep(context, () => setState(_clearProblems)),
        again(AppIcons.camera, ImageSource.camera),
        ?goOn,
      ],
      _Trouble.camera => [again(AppIcons.camera, ImageSource.camera), ?goOn],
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
      return MergeSemantics(
        child: Semantics(
          button: onCamera != null,
          onTapHint: onCamera == null ? null : l.newPhoto,
          child: PaperCard(
            onTap: onCamera,
            child: Column(
              children: [
                const _Plate(),
                const SizedBox(height: Gap.x18),
                Semantics(
                  liveRegion: doing != null,
                  child: Text(
                    doing ?? l.photoTipTitle,
                    textAlign: TextAlign.center,
                    style: context.text.headlineSmall,
                  ),
                ),
                SizedBox(height: doing == null ? Gap.x4 : Gap.x9),
                if (doing == null)
                  Text(
                    l.photoTips,
                    textAlign: TextAlign.center,
                    style: context.text.bodyMedium?.copyWith(color: Hue.ash),
                  )
                else
                  const SizedBox.square(
                    dimension: 21,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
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

    paintFinder(canvas, (Offset.zero & size).deflate(1), arm: Gap.x26);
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
