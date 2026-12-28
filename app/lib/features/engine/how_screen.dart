import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/whole_words.dart';
import '../log/analyser.dart';
import '../pictures/pictures.dart';
import 'engine_text.dart';
import 'meal_map.dart';

/// The dish the page counts with. It is cooked in fat, which is where most
/// guesses go wrong.
final _exampleProvider = FutureProvider.autoDispose<Food?>(
  (ref) => ref.watch(foodsProvider).byId('recipe:dal_tadka'),
);

/// How a meal becomes a number, drawn with the person's own engine.
class HowScreen extends ConsumerStatefulWidget {
  const HowScreen({super.key});

  @override
  ConsumerState<HowScreen> createState() => _HowScreenState();
}

class _HowScreenState extends ConsumerState<HowScreen> {
  int? _open;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final setups = ref.watch(receiversProvider).value ?? const [];
    final names = {for (final s in setups) s.vendor: s.name};
    // A provider that waits for a key or an agreement does nothing yet.
    final engine = {
      for (final e in ref.watch(settingsProvider).engine.entries)
        if (names.containsKey(e.value?.vendor)) e.key: e.value,
    };
    final dish = ref.watch(_exampleProvider).value;
    String by(AiJob j) => switch (engine[j]) {
      final p? => l.modelBy(l.model(p), names[p.vendor]!),
      null => l.jobOff(j),
    };
    Place at(AiJob a, [AiJob? b]) =>
        engine[a] != null || engine[b] != null ? Place.provider : Place.phone;
    List<Widget> jobs(List<AiJob> all) => [
      for (final j in all)
        SignedLine(jobSign(j), l.jobIs(l.job(j), by(j)), small: true),
    ];
    final steps = <_StepText>[
      (
        icon: AppIcons.camera,
        place: Place.you,
        title: l.how1,
        note: l.how1Note,
        more: [
          _p(l.how1Photo),
          _p(l.how1Voice),
          _p(l.how1Other),
          _p(l.how1Scan),
        ],
      ),
      (
        icon: AppIcons.sparkle,
        place: at(AiJob.photo, AiJob.text),
        title: l.how2,
        note: l.how2Note,
        more: [
          _p(l.how2More),
          ...jobs([AiJob.photo, AiJob.speech, AiJob.text]),
        ],
      ),
      (
        icon: AppIcons.table,
        place: Place.phone,
        title: l.how3,
        note: l.how3Note,
        more: [
          _p(l.how3More),
          _p(l.how3Names),
          _p(l.how3Missing),
          OutlinedButton(
            style: smallPill,
            onPressed: () => context.push('/sources'),
            child: PillLabel(AppIcons.book, l.sourcesTitle),
          ),
        ],
      ),
      (
        icon: AppIcons.decide,
        place: at(AiJob.photoDecision, AiJob.textDecision),
        title: l.how4,
        note: l.how4Note,
        more: [
          _p(l.how4More),
          const SureScale(trustThreshold),
          _p(l.how4Judge),
          ...jobs([AiJob.photoDecision, AiJob.textDecision]),
        ],
      ),
      (
        icon: AppIcons.check,
        place: Place.you,
        title: l.how5,
        note: l.how5Note,
        more: [_p(l.how5More)],
      ),
      (
        icon: AppIcons.maths,
        place: Place.phone,
        title: l.how6,
        note: l.how6Note,
        more: [
          if (dish != null)
            WithNumbers(instead: _p(l.how6Hidden), child: _Sum(dish)),
        ],
      ),
      (
        icon: AppIcons.lock,
        place: Place.phone,
        title: l.how7,
        note: l.how7Note,
        more: [_p(l.how7More)],
      ),
      (
        icon: AppIcons.notes,
        place: at(AiJob.summary, AiJob.voice),
        title: l.how8,
        note: l.how8Note,
        more: [
          _p(l.how8More),
          ...jobs([AiJob.summary, AiJob.voice]),
        ],
      ),
    ];
    return AppPage(
      title: l.howTitle,
      children: [
        Semantics(
          header: true,
          child: WholeWords(l.howHeadline, style: context.text.headlineLarge),
        ),
        const SizedBox(height: Gap.x13),
        Text(l.howIntro, style: context.text.bodyLarge),
        const SizedBox(height: Gap.x26),
        const PlaceKey(),
        // The steps say the same, and large words do not fit in the picture.
        if (!context.largeText) ...[
          const SizedBox(height: Gap.x18),
          MealMap(engine, setups),
          const SizedBox(height: Gap.x13),
          Text(
            setups.isEmpty ? l.mapNoteOffline : l.mapNote,
            style: context.text.bodySmall,
          ),
        ],
        SectionTitle(l.howSteps),
        for (final (i, s) in steps.indexed)
          _Step(
            s,
            number: i + 1,
            last: i == steps.length - 1,
            open: _open == i,
            onToggle: () => setState(() => _open = _open == i ? null : i),
          ),
        SectionTitle(l.howLeaves),
        PaperCard(
          padding: const EdgeInsets.all(Gap.x18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Gap.x13,
            children: [
              for (final (icon, what, to) in [
                (
                  AppIcons.photo,
                  l.leavesPhoto,
                  [AiJob.photo, AiJob.photoDecision],
                ),
                (AppIcons.mic, l.leavesVoice, [AiJob.speech]),
                (
                  AppIcons.chat,
                  l.leavesWords,
                  [AiJob.text, AiJob.textDecision],
                ),
                (AppIcons.notes, l.leavesNumbers, [AiJob.summary, AiJob.voice]),
              ])
                SignedLine(
                  icon,
                  l.jobIs(what, switch ({
                    for (final j in to) ?names[engine[j]?.vendor],
                  }) {
                    final n when n.isEmpty => l.leavesNobody,
                    final n => l.names(n),
                  }),
                ),
              SignedLine(
                AppIcons.bowl,
                l.jobIs(
                  l.leavesFood,
                  ref.watch(singlePicturesProvider).value ?? false
                      ? 'jsDelivr'
                      : l.leavesNobody,
                ),
              ),
              SignedLine(AppIcons.lock, l.neverSends),
            ],
          ),
        ),
        const SizedBox(height: Gap.x13),
        OutlinedButton(
          onPressed: () => context.push('/privacy'),
          child: PillLabel(AppIcons.receipt, l.aiActivity),
        ),
        SectionTitle(l.howLimits),
        for (final t in [l.howLimit1, l.howLimit2, l.howLimit3])
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x13),
            child: SignedLine(AppIcons.info, t),
          ),
        Text(l.notMedical, style: context.text.bodySmall),
      ],
    );
  }

  Widget _p(String text) => Text(text);
}

typedef _StepText = ({
  IconData icon,
  Place place,
  String title,
  String note,
  List<Widget> more,
});

/// A stop on the line, which opens in place.
class _Step extends StatelessWidget {
  const _Step(
    this.step, {
    required this.number,
    required this.last,
    required this.open,
    required this.onToggle,
  });

  final _StepText step;
  final int number;
  final bool last;
  final bool open;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final where = switch (step.place) {
      Place.phone => l.placePhone,
      Place.provider => l.placeProvider,
      Place.you => l.placeYou,
    };
    final row = AccordionRow(
      title: step.title,
      open: open,
      onToggle: onToggle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x13,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Tag(where, color: step.place.color),
          ),
          Text(step.note, style: context.text.titleSmall),
          for (final w in step.more)
            w is OutlinedButton
                ? Align(alignment: AlignmentDirectional.centerStart, child: w)
                : w,
        ],
      ),
    );
    if (context.largeText) {
      return Padding(
        padding: const EdgeInsets.only(bottom: Gap.x7),
        child: row,
      );
    }
    return Stack(
      children: [
        // From the middle of this dot to the next one.
        if (!last)
          const PositionedDirectional(
            start: Gap.x42 / 2 - 1,
            top: Gap.x35,
            bottom: 0,
            child: SizedBox(width: 2, child: ColoredBox(color: Hue.carbon)),
          ),
        if (number > 1)
          const PositionedDirectional(
            start: Gap.x42 / 2 - 1,
            top: 0,
            height: Gap.x18,
            child: SizedBox(width: 2, child: ColoredBox(color: Hue.carbon)),
          ),
        Padding(
          padding: const EdgeInsets.only(bottom: Gap.x7),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Gap.x9,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: Gap.x13),
                child: ExcludeSemantics(child: PlaceDot(step.icon, step.place)),
              ),
              Expanded(child: row),
            ],
          ),
        ),
      ],
    );
  }
}

/// The app's own maths for one katori of a dish, and what the oil changes.
class _Sum extends StatelessWidget {
  const _Sum(this.food);

  final Food food;

  @override
  Widget build(BuildContext context) {
    final l = context.l, p = food.defaultPortion;
    double kcal(FatLevel f) => calculate(food, p.grams, fat: f).kcal;
    final most = kcal(FatLevel.values.last);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x13,
      children: [
        Text(
          l.how6Sum(
            l.portion(context.units, p.quantity, p.unit, p.grams),
            l.food(food),
            fmt(food.per100g.kcal),
            fmt(kcal(FatLevel.normal)),
          ),
        ),
        Text(l.how6Oil),
        for (final f in FatLevel.values)
          MergeSemantics(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Gap.x4,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: Gap.x9,
                  children: [
                    Flexible(child: Text(l.fat(f))),
                    Text(l.kcal(fmt(kcal(f)))),
                  ],
                ),
                ExcludeSemantics(child: Bar(value: kcal(f) / most)),
              ],
            ),
          ),
      ],
    );
  }
}
