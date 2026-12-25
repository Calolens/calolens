import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';
import 'summary.dart';

/// Shown after saving: the totals and a short summary.
class SavedScreen extends ConsumerStatefulWidget {
  const SavedScreen(this.mealId, {super.key});

  final String mealId;

  @override
  ConsumerState<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends ConsumerState<SavedScreen> {
  AudioPlayer? _player;
  Meal? _meal;
  MealSummary? _summary;
  bool _speaking = false;
  Object? _voiceError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final meal = await ref.read(diaryProvider).meal(widget.mealId);
    if (!mounted || meal == null) return;
    setState(() => _meal = meal);
    final s = await ref.read(summariesProvider).write(context.l, meal);
    if (mounted) setState(() => _summary = s);
  }

  @override
  void dispose() {
    _player?.dispose();
    super.dispose();
  }

  Future<void> _speak() async {
    setState(() {
      _speaking = true;
      _voiceError = null;
    });
    try {
      final wav = await ref
          .read(summariesProvider)
          .speak(_summary!.text, byAi: _summary!.byAi);
      if (wav != null && mounted) {
        await (_player ??= AudioPlayer()).play(
          BytesSource(wav, mimeType: 'audio/wav'),
        );
      }
    } on Exception catch (e) {
      if (mounted) setState(() => _voiceError = e);
    }
    if (mounted) setState(() => _speaking = false);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, meal = _meal, s = _summary;
    final ai = ref.watch(activeAiProvider).value;
    final aiWrites = ai != null && ref.watch(settingsProvider).aiSummaries;
    return Scaffold(
      body: SafeArea(
        child: PageBody(
          top: 32,
          children: [
            const Center(child: _Tick()),
            const SizedBox(height: 20),
            Semantics(
              header: true,
              child: Text(
                l.savedTitle,
                textAlign: TextAlign.center,
                style: context.text.headlineLarge,
              ),
            ),
            if (meal != null) ...[
              // The app's own summary already names the foods.
              if (aiWrites) ...[
                const SizedBox(height: 8),
                Text(
                  meal.entries.map((e) => e.foodName).join(' · '),
                  textAlign: TextAlign.center,
                  style: context.text.bodyLarge?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: 24),
              WithNumbers(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: CloudCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 20,
                      children: [
                        CountTo(
                          meal.total.kcal,
                          format: (v) => l.kcal(fmt(v)),
                          style: context.text.displaySmall,
                        ),
                        MacroRow(meal.total),
                      ],
                    ),
                  ),
                ),
              ),
              CloudCard(
                child: AnimatedSize(
                  duration: Motion.of(context, Motion.move),
                  curve: Motion.curve,
                  alignment: Alignment.topCenter,
                  child: s == null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 14,
                          children: [
                            Text(
                              l.writingSummary,
                              style: context.text.bodySmall,
                            ),
                            const TextShimmer(),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 10,
                          children: [
                            SelectableText(
                              s.text,
                              style: context.text.bodyLarge?.copyWith(
                                height: 1.5,
                              ),
                            ),
                            Text(
                              s.byAi && ai != null
                                  ? l.writtenBy(ai.name)
                                  : l.writtenHere,
                              style: context.text.bodySmall,
                            ),
                            if (s.error != null && ai != null)
                              Text(
                                l.aiError(s.error!, ai.name),
                                style: context.text.bodySmall,
                              ),
                            if (ai?.provider.speaker != null)
                              OutlinedButton.icon(
                                onPressed: _speaking ? null : _speak,
                                icon: const Icon(Icons.volume_up_outlined),
                                label: Text(
                                  _speaking ? l.preparingVoice : l.readAloud,
                                ),
                              ),
                            if (_voiceError != null && ai != null)
                              Text(l.aiError(_voiceError!, ai.name)),
                          ],
                        ),
                ),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: BottomAction(
        child: FilledButton(
          onPressed: () => context.go('/'),
          child: Text(l.done),
        ),
      ),
    );
  }
}

/// A tick that pops in once.
class _Tick extends StatelessWidget {
  const _Tick();

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Motion.of(context, Motion.count),
      curve: Curves.easeOutBack,
      builder: (_, v, child) => Transform.scale(scale: v, child: child),
      child: IconDisc(
        Icons.check_rounded,
        size: 72,
        color: context.palette.good,
        ink: const Color(0xFF1F2025),
      ),
    ),
  );
}
