import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/whole_words.dart';
import 'figure/exercise_sheet.dart';
import 'figure/figure.dart';
import 'workout_text.dart';

/// Chooses an exercise. One tap gives it back.
class ExercisesScreen extends ConsumerStatefulWidget {
  const ExercisesScreen({super.key});

  @override
  ConsumerState<ExercisesScreen> createState() => _ExercisesScreenState();
}

class _ExercisesScreenState extends ConsumerState<ExercisesScreen> {
  final _field = TextEditingController();

  /// Null for every muscle. The other null, for cardio, is inside.
  (Muscle?,)? _muscle;
  bool _noGear = false;

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  static String _plain(String s) =>
      s.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ');

  Future<void> _addOwn(String name) async {
    final made = await showAppSheet<(Muscle?, ExerciseKind)>(
      context,
      title: name,
      builder: (_) => const _OwnExercise(),
    );
    if (made == null || !mounted) return;
    final x = await ref
        .read(trainingProvider)
        .addExercise(name, made.$1, made.$2);
    if (mounted) context.pop(x);
  }

  Future<void> _show(Exercise e) async {
    if (await showExercise(context, e, add: true) && mounted) context.pop(e);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, all = ref.watch(exercisesProvider).value ?? exercises;
    Widget figure(Exercise e) => ExerciseFigure(e, onTap: () => _show(e));
    final typed = _field.text.trim();
    final words = _plain(typed).split(' ').where((w) => w.isNotEmpty);
    final shown = [
      for (final e in all)
        if (_muscle == null || e.main == _muscle!.$1)
          if (!_noGear || e.gear == Gear.none)
            if (words.every(_plain('${e.name} ${l.muscle(e.main)}').contains))
              e,
    ];
    final own =
        typed.length > 1 && all.every((e) => _plain(e.name) != _plain(typed));
    Widget chip(String text, bool on, VoidCallback onTap) => ChoiceChip(
      // Large text in Tamil needs a second line on a small phone.
      label: Text(text, softWrap: true, maxLines: 2),
      selected: on,
      onSelected: (_) {
        Feel.select();
        setState(onTap);
      },
    );
    return AppPage(
      title: l.exercises,
      children: [
        LayoutBuilder(
          builder: (context, box) {
            // Beside the icon and the edges of the field.
            final fits =
                textSize(
                  context,
                  l.searchExercise,
                  context.text.bodyLarge!,
                ).width <
                box.maxWidth - Gap.x80;
            return TextField(
              controller: _field,
              textInputAction: TextInputAction.search,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: fits ? l.searchExercise : l.search,
                prefixIcon: const Icon(AppIcons.search),
                suffixIcon: typed.isEmpty
                    ? null
                    : CircleButton(
                        icon: AppIcons.close,
                        label: l.clear,
                        bare: true,
                        onTap: () => setState(_field.clear),
                      ),
              ),
            );
          },
        ),
        const SizedBox(height: Gap.x13),
        Wrap(
          spacing: Gap.x7,
          runSpacing: Gap.x7,
          children: [
            chip(l.noEquipment, _noGear, () => _noGear = !_noGear),
            for (final m in <Muscle?>[...Muscle.values, null])
              chip(
                l.muscle(m),
                _muscle != null && _muscle!.$1 == m,
                () =>
                    _muscle = _muscle != null && _muscle!.$1 == m ? null : (m,),
              ),
          ],
        ),
        const SizedBox(height: Gap.x18),
        for (final e in shown)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: RowTile(
              leading: context.largeText ? null : figure(e),
              above: context.largeText ? figure(e) : null,
              title: e.name,
              note: l.muscles(e),
              trailing: const PlusMark(Mark.plus),
              onTap: () => context.pop(e),
            ),
          ),
        if (own)
          RowTile(
            icon: AppIcons.add,
            title: l.ownExercise(typed),
            note: l.ownExerciseNote,
            onTap: () => _addOwn(typed),
          ),
      ],
    );
  }
}

/// The muscle of an own exercise, and what is written down for it.
class _OwnExercise extends StatefulWidget {
  const _OwnExercise();

  @override
  State<_OwnExercise> createState() => _OwnExerciseState();
}

class _OwnExerciseState extends State<_OwnExercise> {
  (Muscle?,)? _muscle;
  ExerciseKind _kind = ExerciseKind.load;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.ownExerciseMuscle, style: context.text.titleMedium),
        const SizedBox(height: Gap.x11),
        Wrap(
          spacing: Gap.x7,
          runSpacing: Gap.x7,
          children: [
            for (final m in <Muscle?>[...Muscle.values, null])
              ChoiceChip(
                label: Text(l.muscle(m), softWrap: true, maxLines: 2),
                selected: _muscle != null && _muscle!.$1 == m,
                onSelected: (_) {
                  Feel.select();
                  setState(() {
                    _muscle = (m,);
                    if (m == null) {
                      _kind = ExerciseKind.cardio;
                    } else if (_kind == ExerciseKind.cardio) {
                      _kind = ExerciseKind.load;
                    }
                  });
                },
              ),
          ],
        ),
        if (_muscle?.$1 != null) ...[
          const SizedBox(height: Gap.x26),
          Text(l.ownExerciseKind, style: context.text.titleMedium),
          const SizedBox(height: Gap.x11),
          Segments<ExerciseKind>(
            options: [
              for (final k in ExerciseKind.values)
                if (k != ExerciseKind.cardio) (k, l.kind(k)),
            ],
            value: _kind,
            onChanged: (k) => setState(() => _kind = k),
          ),
        ],
        const SizedBox(height: Gap.x26),
        FilledButton(
          onPressed: _muscle == null
              ? null
              : () => Navigator.pop(context, (_muscle!.$1, _kind)),
          child: Text(l.addExercise),
        ),
      ],
    );
  }
}
