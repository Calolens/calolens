import 'dart:io';
import 'dart:typed_data';

import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/temp_files.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';
import '../food/portion_sheet.dart';
import '../quick_match/quick_match.dart';
import '../quick_match/quick_match_card.dart';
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
  String? _notice;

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
    final l = context.l;
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 2048,
        maxHeight: 2048,
        requestFullMetadata: false,
      );
      if (file != null) await _use(file);
    } on Exception {
      if (mounted) setState(() => _notice = l.cameraFailed);
    }
  }

  Future<void> _use(XFile file) async {
    setState(() {
      _busy = true;
      _error = null;
      _notice = null;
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
      if (ready == null) _notice = context.l.photoUnreadable;
    });
  }

  Future<void> _suggest(File model) async {
    final l = context.l;
    setState(() {
      _busy = true;
      _askedAi = null;
      _error = null;
      _notice = null;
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
      if (found == null) _notice = l.quickMatchBroken;
      if (found?.isEmpty ?? false) _notice = l.noFoodInPhoto;
    });
  }

  Future<void> _choose(Food food) async {
    final r = await showPortionSheet(context, food);
    if (r == null || !mounted) return;
    final empty = MealDraft.empty(ref.read(selectedDayProvider), widget.slot);
    context.pushReplacement(
      '/review',
      extra: MealDraft(
        id: empty.id,
        loggedAt: empty.loggedAt,
        slot: empty.slot,
        photo: _photo,
        items: [DraftItem.pick(food, r.$1, Origin.quickMatch, fat: r.$2)],
      ),
    );
  }

  Future<void> _analyse(ActiveAi ai) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _askedAi = ai.name;
      _error = null;
      _notice = null;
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
          _notice = context.l.noFoodInPhoto;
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
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, ai = ref.watch(activeAiProvider).value;
    final photo = _photo, quick = ref.watch(quickMatchProvider);
    return AppPage(
      title: l.photoTitle,
      note: ai == null ? null : l.photoGoesTo(ai.name),
      action: photo == null
          ? Row(
              spacing: 12,
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _busy ? null : () => _pick(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library_outlined),
                    label: Text(l.gallery),
                  ),
                ),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _busy ? null : () => _pick(ImageSource.camera),
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: Text(l.camera),
                  ),
                ),
              ],
            )
          : ai != null
          ? FilledButton(
              onPressed: _busy ? null : () => _analyse(ai),
              child: BusyLabel(l.findFoods, busy: _busy),
            )
          : FilledButton(
              onPressed: () => context.push('/ai'),
              child: Text(l.setUpAi),
            ),
      children: [
        _Frame(photo: photo, busy: _busy && photo != null),
        if (photo != null) ...[
          const SizedBox(height: 12),
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : () => _pick(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(l.gallery),
                ),
              ),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : () => _pick(ImageSource.camera),
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: Text(l.camera),
                ),
              ),
            ],
          ),
        ],
        if (_busy && _askedAi != null) ...[
          const SizedBox(height: 16),
          Semantics(
            liveRegion: true,
            child: Text(
              l.analysing(_askedAi!),
              textAlign: TextAlign.center,
              style: context.text.titleSmall,
            ),
          ),
        ],
        if (_notice != null) ...[
          const SizedBox(height: 16),
          AskBox(child: Text(_notice!)),
        ],
        if (_error != null && ai != null) ...[
          const SizedBox(height: 16),
          AiFailure(error: _error!, provider: ai.name),
        ],
        if (photo != null && ai != null) ...[
          const SizedBox(height: 16),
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
        ],
        if (ai == null) ...[
          const SizedBox(height: 16),
          Text(
            l.photoNeedsAi,
            textAlign: TextAlign.center,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          if (photo == null) ...[
            const SizedBox(height: 12),
            Center(
              child: OutlinedButton(
                onPressed: () => context.push('/ai'),
                child: Text(l.setUpAi),
              ),
            ),
          ],
        ],
        const SizedBox(height: 16),
        if (quick is QuickMatchReady) ...[
          if (photo != null)
            OutlinedButton.icon(
              onPressed: _busy ? null : () => _suggest(quick.model),
              icon: const Icon(Icons.phone_android_rounded),
              label: Text(l.quickMatchUse),
            ),
          if (_suggestions?.isNotEmpty ?? false) ...[
            SectionTitle(l.quickMatchPick),
            Wrap(
              spacing: 8,
              children: [
                for (final f in _suggestions!)
                  ActionChip(label: Text(f.title), onPressed: () => _choose(f)),
              ],
            ),
          ],
        ] else if (ai == null || _error != null)
          // An offer only for people without AI, or when it just failed.
          const QuickMatchCard(),
      ],
    );
  }
}

/// The photo, or a tip on how to take one. A light moves over it while the
/// food is being found.
class _Frame extends StatefulWidget {
  const _Frame({required this.photo, required this.busy});

  final Uint8List? photo;
  final bool busy;

  @override
  State<_Frame> createState() => _FrameState();
}

class _FrameState extends State<_Frame> with SingleTickerProviderStateMixin {
  late final _scan = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  void _run() => widget.busy && !MediaQuery.disableAnimationsOf(context)
      ? _scan.repeat(reverse: true)
      : _scan.stop();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _run();
  }

  @override
  void didUpdateWidget(_Frame old) {
    super.didUpdateWidget(old);
    if (old.busy != widget.busy) _run();
  }

  @override
  void dispose() {
    _scan.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, photo = widget.photo;
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: ClipRRect(
        borderRadius: Radii.image,
        child: ColoredBox(
          color: context.palette.card,
          child: AnimatedSwitcher(
            duration: Motion.of(context, Motion.move),
            child: photo == null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 16,
                        children: [
                          IconDisc(
                            Icons.photo_camera_outlined,
                            size: 72,
                            color: context.colors.surface,
                          ),
                          Flexible(
                            child: Text(
                              l.photoTips,
                              textAlign: TextAlign.center,
                              style: context.text.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : Stack(
                    key: ValueKey(photo),
                    fit: StackFit.expand,
                    children: [
                      Semantics(
                        label: l.mealPhoto,
                        image: true,
                        child: Image.memory(photo, fit: BoxFit.cover),
                      ),
                      if (widget.busy)
                        AnimatedBuilder(
                          animation: _scan,
                          builder: (_, _) => Align(
                            alignment: Alignment(
                              0,
                              -1.4 +
                                  2.8 * Curves.easeInOut.transform(_scan.value),
                            ),
                            child: const FractionallySizedBox(
                              widthFactor: 1,
                              heightFactor: 0.35,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0x00FFFFFF),
                                      Color(0x80FFFFFF),
                                      Color(0x00FFFFFF),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
