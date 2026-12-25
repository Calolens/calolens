import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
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
    return Scaffold(
      appBar: AppBar(title: Text(l.savedTitle)),
      body: PageBody(
        children: [
          if (meal != null) ...[
            Text(
              meal.entries.map((e) => e.foodName).join(', '),
              style: context.text.titleMedium,
            ),
            const SizedBox(height: 16),
            WithNumbers(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 16,
                children: [
                  Text(
                    l.kcal(fmt(meal.total.kcal)),
                    style: context.text.displaySmall,
                  ),
                  MacroRow(meal.total),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: s == null
                    ? Row(
                        spacing: 12,
                        children: [
                          const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          Expanded(child: Text(l.writingSummary)),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 8,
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
                            TextButton.icon(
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
          const SizedBox(height: 24),
          FilledButton(onPressed: () => context.go('/'), child: Text(l.done)),
        ],
      ),
    );
  }
}
