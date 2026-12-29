import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/icons.dart';
import '../../../core/language.dart';
import '../../../core/motion.dart';
import '../../../core/settings.dart';
import '../../../core/state.dart';
import '../../../core/text.dart';
import '../../../core/theme.dart';
import '../../../core/units.dart';
import '../../../widgets/controls.dart';
import '../../../widgets/signed_line.dart';
import '../../log/confetti.dart';
import '../../reminders/notifications_screen.dart';
import '../onboarding_screen.dart';
import '../stage.dart';

StartPage appPage(StartContext c) {
  final l = c.context.l, s = c.settings;
  return StartPage(
    stage: 0.17,
    cue: Cue(Act.app, on: [s.hideNumbers, s.keepPhotos, s.lockBackup]),
    title: l.startApp,
    children: [
      SwitchRow(
        icon: AppIcons.eyeOff,
        title: l.hideNumbers,
        value: s.hideNumbers,
        onChanged: (v) => c.change((s) => s.copyWith(hideNumbers: v)),
      ),
      const SizedBox(height: Gap.x4),
      SwitchRow(
        icon: AppIcons.photo,
        title: l.keepPhotos,
        value: s.keepPhotos,
        onChanged: (v) => c.change((s) => s.copyWith(keepPhotos: v)),
      ),
      const SizedBox(height: Gap.x4),
      SwitchRow(
        icon: AppIcons.lock,
        title: l.startLock,
        value: s.lockBackup,
        onChanged: (v) => c.change((s) => s.copyWith(lockBackup: v)),
      ),
      const SizedBox(height: Gap.x4),
      const MealReminderSwitch(),
      const SizedBox(height: Gap.x18),
      Text(
        l.nutrientsShown,
        textAlign: TextAlign.center,
        style: c.context.text.titleMedium,
      ),
      const SizedBox(height: Gap.x9),
      Wrap(
        alignment: WrapAlignment.center,
        spacing: Gap.x7,
        runSpacing: Gap.x4,
        children: [
          for (final e in Extra.values)
            FilterChip(
              label: Text(l.extra(e)),
              selected: s.nutrients.contains(e),
              onSelected: (on) {
                Feel.select();
                c.change(
                  (s) => s.copyWith(
                    nutrients: on
                        ? {...s.nutrients, e}
                        : ({...s.nutrients}..remove(e)),
                  ),
                );
              },
            ),
        ],
      ),
    ],
  );
}

StartPage aiPage(StartContext c) {
  final l = c.context.l;
  final by = c.settings.engine.values.firstOrNull?.vendor;
  return StartPage(
    stage: 0.42,
    cue: const Cue(Act.ai),
    title: l.startAi,
    note: by == null ? l.startAiNote : l.startAiConnected(by.label),
    actions: by != null
        ? null
        : [
            FilledButton(
              onPressed: () => c.context.push('/ai/${AiVendor.sarvam.name}'),
              child: Text(l.startAiConnect),
            ),
            OutlinedButton(onPressed: c.next, child: Text(l.startLater)),
          ],
    children: const [],
  );
}

StartPage readyPage(StartContext c) {
  final l = c.context.l, a = c.answers, f = c.form;
  final units = c.context.units;
  return StartPage(
    cue: const Cue(Act.ready),
    title: l.startReady,
    note: l.startReadyNote,
    over: const _Party(),
    actions: [
      ActionPill(
        icon: c.again ? AppIcons.check : AppIcons.diary,
        label: c.again ? l.done : l.startDiary,
        onPressed: () => c.once(() => c.finish(party: true)),
      ),
    ],
    children: [
      Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Gap.x9,
          children: [
            for (final (icon, text) in [
              (
                AppIcons.goal,
                switch (f.storedKcal) {
                  final kcal? => l.goalSaved(fmt(kcal)),
                  null => l.startNoGoal,
                },
              ),
              (AppIcons.protein, a.followed?.row.name ?? l.startNoPlan),
              (
                AppIcons.globe,
                l.list([
                  c.ref.watch(appLanguageProvider).name,
                  units == Units.us ? l.unitsUs : l.unitsMetric,
                ]),
              ),
            ])
              SignedLine(icon, text, fill: false),
          ],
        ),
      ),
      const SizedBox(height: Gap.x18),
      Center(
        child: OutlinedButton.icon(
          style: smallPill,
          onPressed: () => c.context.push('/guides'),
          icon: const Icon(AppIcons.guides, size: 18),
          label: Text(l.guides),
        ),
      ),
    ],
  );
}

class _Party extends StatefulWidget {
  const _Party();

  @override
  State<_Party> createState() => _PartyState();
}

class _PartyState extends State<_Party> {
  @override
  void initState() {
    super.initState();
    Feel.cheer();
  }

  @override
  Widget build(BuildContext context) =>
      const IgnorePointer(child: Confetti(on: true, child: SizedBox.expand()));
}
