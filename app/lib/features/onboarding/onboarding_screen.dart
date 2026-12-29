import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/settings.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/opening.dart';
import '../goals/goal_form.dart';
import '../guides/guide.dart';
import 'answers.dart';
import 'pages/app_pages.dart';
import 'pages/body_pages.dart';
import 'pages/food_pages.dart';
import 'pages/how_pages.dart';
import 'pages/training_pages.dart';
import 'stage.dart';

/// One page of the onboarding.
class StartPage {
  const StartPage({
    required this.cue,
    required this.title,
    required this.children,
    this.note,
    this.guide,
    this.over,
    this.actions,
    this.onNext,
    this.stage = 0.31,
    this.part = 0,
  });

  final Cue cue;
  final String title;
  final String? note;

  /// The control of the page, below its words.
  final List<Widget> children;
  final GuideId? guide;

  /// What lies on the stage, in front of the dots.
  final Widget? over;

  /// How much of the page the stage takes.
  final double stage;

  /// Which part of its act it is. Another one comes in like a page.
  final int part;

  /// In place of "Next".
  final List<Widget>? actions;

  /// What "Next" stores before the page goes.
  final Future<void> Function()? onNext;
}

/// What a page can use.
class StartContext {
  const StartContext(
    this.context,
    this.ref,
    this.answers, {
    required this.again,
    required this.next,
    required this.finish,
    required this.once,
    required this.goTo,
    required this.step,
  });

  final BuildContext context;
  final WidgetRef ref;
  final Answers answers;

  /// Played again from Settings.
  final bool again;
  final Future<void> Function() next;
  final Future<void> Function({bool party}) finish;

  /// Runs what a button does. A second tap at once, or one right after the page
  /// came, does nothing.
  final Future<void> Function(Future<void> Function()) once;
  final void Function(Act) goTo;

  /// Another step of the same page.
  final void Function(int) step;

  GoalForm get form => answers.form;
  AppSettings get settings => ref.watch(settingsProvider);
  void change(AppSettings Function(AppSettings) f) =>
      ref.read(settingsProvider.notifier).change(f);
}

/// The first start: the three dots ask one thing on each page and set up the
/// app with the answers. See Onboarding in DESIGN.md.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key, this.again = false});

  final bool again;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final _a = Answers(
    GoalForm(ref.read(databaseProvider), ref.read(diaryProvider)),
    ref.read(trainingProvider),
  )..addListener(() => mounted ? setState(() {}) : null);

  late Act _act = widget.again
      ? Act.hello
      : Act.values.asNameMap()[ref.read(settingsProvider).startPage] ??
            Act.hello;
  final _scroll = ScrollController();

  /// Runs right after a page came, so that a double tap skips no question.
  Timer? _fresh;
  bool _forward = true, _leaving = false, _busy = false, _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _a.form.units = context.units;
    if (_loaded) return;
    _loaded = true;
    _a.load();
  }

  @override
  void dispose() {
    _fresh?.cancel();
    _a.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _show(Act act, {required bool forward}) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _forward = forward;
      _act = act;
    });
    _fresh?.cancel();
    _fresh = Timer(Motion.move, () {});
    if (_scroll.hasClients) _scroll.jumpTo(0);
    if (widget.again) return;
    ref
        .read(settingsProvider.notifier)
        .change((s) => s.copyWith(startPage: act.name));
  }

  Future<void> _next() async {
    if (_busy || _leaving) return;
    _busy = true;
    try {
      // Kept at once, so that nothing is asked twice after the app was closed.
      if (!widget.again && !_a.form.hasGoal) await _a.form.keepAnswers();
    } finally {
      _busy = false;
    }
    if (!mounted) return;
    final all = _a.pages;
    final to = all.where((a) => a.index > _act.index).firstOrNull;
    if (to == null) return _finish(party: true);
    Feel.turn();
    _show(to, forward: true);
  }

  bool _acting = false;

  Future<void> _once(Future<void> Function() action) async {
    if (_acting || _leaving || (_fresh?.isActive ?? false)) return;
    _acting = true;
    try {
      await action();
    } finally {
      _acting = false;
    }
  }

  /// Another step of logging a meal.
  void _step(int to) {
    if (_fresh?.isActive ?? false) return;
    _fresh = Timer(Motion.move, () {});
    _forward = to > _a.step;
    _a.change(() => _a.step = to);
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  void _back() {
    if (_act == Act.log && _a.step > 0 && _a.step < Answers.logSteps) {
      Feel.turn();
      return _step(_a.step - 1);
    }
    final to = _a.pages.where((a) => a.index < _act.index).lastOrNull;
    if (to == null) return;
    Feel.turn();
    _show(to, forward: false);
  }

  /// Opens the diary, or goes back to Settings when it was played again.
  Future<void> _finish({bool party = false}) async {
    if (_leaving) return;
    _leaving = true;
    final router = GoRouter.of(context), l = context.l;
    final overlay = Navigator.of(context, rootNavigator: true).overlay!;
    final still = MediaQuery.disableAnimationsOf(context);
    // With a goal, a new answer only counts once the goal page has taken it.
    final dropped = _a.form.hasGoal && _a.form.changed;
    if (!_a.form.hasGoal) await _a.form.keepAnswers();
    if (!mounted) return;
    if (!party && !dropped) showMessage(context, l.startSkipped);
    if (widget.again) return Navigator.of(context).pop();
    await ref
        .read(settingsProvider.notifier)
        .change((s) => s.copyWith(onboarded: true, startPage: ''));
    if (party && !still) {
      // The dots fall once more and open as the lens, as at every start.
      late final OverlayEntry entry;
      entry = OverlayEntry(
        builder: (_) => Opening(
          ready: true,
          onDone: () => entry
            ..remove()
            ..dispose(),
        ),
      );
      overlay.insert(entry);
    }
    router.go('/');
  }

  StartPage _page(StartContext c) => switch (_act) {
    Act.hello => helloPage(c),
    Act.known => knownPage(c),
    Act.energy => energyPage(c),
    Act.balance => balancePage(c),
    Act.three => threePage(c),
    Act.day => dayPage(c),
    Act.log => logPage(c),
    Act.plate => platePage(c),
    Act.kitchen => kitchenPage(c),
    Act.age => agePage(c),
    Act.height => heightPage(c),
    Act.weight => weightPage(c),
    Act.fat => fatPage(c),
    Act.move => movePage(c),
    Act.training => trainingPage(c),
    Act.plan => planPage(c),
    Act.aim => aimPage(c),
    Act.goal => goalPage(c),
    Act.app => appPage(c),
    Act.ai => aiPage(c),
    Act.ready => readyPage(c),
  };

  @override
  Widget build(BuildContext context) {
    // An answer given here counts at once, even before it is stored.
    _a.newToCalories ??= ref.watch(
      settingsProvider.select((s) => s.newToCalories),
    );
    // The answers so far decide which pages there are.
    if (!_a.ready && _act != Act.hello) return const Scaffold();
    final l = context.l, pages = _a.pages;
    // An answer can take its own page away, such as after a restart.
    if (!pages.contains(_act)) {
      _act = pages.lastWhere(
        (a) => a.index <= _act.index,
        orElse: () => Act.hello,
      );
    }
    final at = pages.indexOf(_act), first = at == 0;
    final page = _page(
      StartContext(
        context,
        ref,
        _a,
        again: widget.again,
        next: () async => _fresh?.isActive ?? false ? null : _next(),
        finish: _finish,
        once: _once,
        goTo: (a) => _show(a, forward: a.index > _act.index),
        step: _step,
      ),
    );
    // The phone's own bars are no room for the page.
    final height =
        MediaQuery.sizeOf(context).height -
        MediaQuery.viewPaddingOf(context).vertical;
    final answered = _a.answered(_act);
    Future<void> go() => _once(() async {
      await page.onNext?.call();
      if (mounted) await _next();
    });

    return PopScope(
      canPop: first || _leaving,
      onPopInvokedWithResult: (gone, _) => gone ? null : _back(),
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Gap.page - CircleButton.inset,
                    ),
                    child: SizedBox(
                      height: 52,
                      child: Row(
                        children: [
                          SizedBox(
                            width: CircleButton.area,
                            child: first && !widget.again
                                ? null
                                : CircleButton(
                                    icon: AppIcons.back,
                                    label: MaterialLocalizations.of(context)
                                        .backButtonTooltip,
                                    bare: true,
                                    onTap: first
                                        ? () => Navigator.of(context).pop()
                                        : _back,
                                  ),
                          ),
                          Expanded(
                            child: Semantics(
                              label: l.startPageOf(at + 1, pages.length),
                              child: _HowFar((at + 1) / pages.length),
                            ),
                          ),
                          _act == Act.ready
                              ? const SizedBox(width: CircleButton.area)
                              : _Skip(onTap: _finish),
                        ],
                      ),
                    ),
                  ),
                  AnimatedContainer(
                    duration: Motion.of(context, Motion.move),
                    curve: Motion.curve,
                    height: context.largeText
                        ? 110
                        : math.max(
                            110,
                            height * page.stage * (height < 700 ? 0.84 : 1),
                          ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Gap.page),
                      child: Stage(page.cue, child: page.over),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _scroll,
                      padding: const EdgeInsets.fromLTRB(
                        Gap.page,
                        Gap.x18,
                        Gap.page,
                        Gap.x18,
                      ),
                      child: AnimatedSwitcher(
                        duration: Motion.of(context, Motion.move),
                        reverseDuration: Motion.of(context, Motion.press),
                        switchInCurve: Motion.curve,
                        layoutBuilder: (now, before) => Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            for (final w in before)
                              Positioned.fill(
                                child: OverflowBox(
                                  maxHeight: double.infinity,
                                  alignment: Alignment.topCenter,
                                  child: ExcludeSemantics(child: w),
                                ),
                              ),
                            ?now,
                          ],
                        ),
                        transitionBuilder: (child, t) => FadeTransition(
                          opacity: t,
                          child: AnimatedBuilder(
                            animation: t,
                            builder: (_, c) => Transform.translate(
                              offset: Offset(
                                (1 - t.value) *
                                    Gap.x42 *
                                    (_forward == context.ltr ? 1 : -1),
                                0,
                              ),
                              child: c,
                            ),
                            child: child,
                          ),
                        ),
                        child: Column(
                          key: ValueKey((_act, page.part)),
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Semantics(
                              header: true,
                              child: Text(
                                page.title,
                                textAlign: TextAlign.center,
                                style: height < 700
                                    ? context.text.headlineMedium
                                    : context.text.headlineLarge,
                              ),
                            ),
                            if (page.note case final note?) ...[
                              const SizedBox(height: Gap.x7),
                              Text(
                                note,
                                textAlign: TextAlign.center,
                                style: context.text.bodyMedium,
                              ),
                            ],
                            const SizedBox(height: Gap.x18),
                            ...page.children,
                            if (page.guide case final g?) ...[
                              const SizedBox(height: Gap.x13),
                              Center(child: _GuidePill(g)),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomAction(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Gap.x7,
            children:
                page.actions ??
                [
                  if (answered)
                    FilledButton(
                      onPressed: _a.ready ? go : null,
                      child: Text(l.startNext),
                    )
                  else
                    OutlinedButton(
                      onPressed: _a.ready ? go : null,
                      child: Text(l.startNotNow),
                    ),
                ],
          ),
        ),
      ),
    );
  }
}

/// Very small, but with room for a thumb.
class _Skip extends StatelessWidget {
  const _Skip({required this.onTap});

  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: InkWell(
      customBorder: const StadiumBorder(),
      onTap: () {
        Feel.press();
        onTap();
      },
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
        child: Center(
          widthFactor: 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Gap.x4),
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.5,
              child: Text(
                context.l.startSkip,
                style: context.text.bodySmall?.copyWith(
                  fontSize: 13,
                  color: Hue.ash,
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Three parts that fill one after the other, in the colours of the dots.
class _HowFar extends StatelessWidget {
  const _HowFar(this.share);

  final double share;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: share),
    duration: Motion.of(context, Motion.count),
    curve: Motion.curve,
    builder: (_, v, _) => Row(
      spacing: Gap.x4,
      children: [
        for (final (i, c) in [Hue.pink, Hue.yellow, Hue.blue].indexed)
          Expanded(
            child: Container(
              height: 6,
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(
                color: Hue.plaster,
                borderRadius: Radii.button,
              ),
              foregroundDecoration: const BoxDecoration(
                borderRadius: Radii.button,
                border: Border.fromBorderSide(hairline),
              ),
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: math.min(1, math.max(0, v * 3 - i)),
                child: ColoredBox(color: c, child: const SizedBox.expand()),
              ),
            ),
          ),
      ],
    ),
  );
}

/// The way to the guide about this question.
class _GuidePill extends StatelessWidget {
  const _GuidePill(this.guide);

  final GuideId guide;

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    style: smallPill,
    onPressed: () => context.push(guide.path),
    icon: Icon(guide.icon, size: 18),
    label: Text(
      guide.title(context.l),
      semanticsLabel: '${context.l.guide}: ${guide.title(context.l)}',
    ),
  );
}

extension on BuildContext {
  bool get ltr => Directionality.of(this) == TextDirection.ltr;
}
