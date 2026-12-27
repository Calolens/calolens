import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/language.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';

/// First start: the poster of the app, and one tap to begin. Everything works
/// without AI, so that is offered as a second, quieter way in.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  bool _leaving = false;

  /// Opens the diary, with [pages] on top of it.
  Future<void> _start([List<String> pages = const []]) async {
    if (_leaving) return;
    _leaving = true;
    final router = GoRouter.of(context);
    await ref
        .read(settingsProvider.notifier)
        .change((s) => s.copyWith(onboarded: true));
    router.go('/');
    for (final page in pages) {
      router.push<void>(page).ignore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, height = MediaQuery.sizeOf(context).height;
    // On a short page only the green pill stays in reach. The rest scrolls,
    // so that the page can say what it is about.
    final short = context.largeText || height < 600;
    final more = [
      RowTile(
        icon: AppIcons.sparkle,
        title: l.connectSarvam,
        note: l.connectSarvamNote,
        // The list of providers is one step back.
        onTap: () => _start(['/engine', '/ai/${AiVendor.sarvam.name}']),
      ),
      const SizedBox(height: Gap.x13),
      Text(
        l.notMedical,
        textAlign: short ? TextAlign.start : TextAlign.center,
        style: context.text.bodySmall,
      ),
    ];
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    Gap.page,
                    Gap.x18,
                    Gap.page,
                    height >= 850
                        ? Gap.x80
                        : height >= 700
                        ? Gap.x42
                        : Gap.x26,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          spacing: Gap.x7,
                          children: [
                            const ConfettiDots(),
                            Expanded(
                              child: Text(
                                'CaloLens',
                                style: context.text.titleMedium,
                              ),
                            ),
                            OutlinedButton.icon(
                              style: smallPill,
                              onPressed: () => context.push('/language'),
                              icon: const Icon(AppIcons.globe, size: 18),
                              label: Text(
                                ref.watch(appLanguageProvider).name,
                                semanticsLabel:
                                    '${l.appLanguage}: ${ref.watch(appLanguageProvider).name}',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Gap.x18),
                        Semantics(
                          header: true,
                          child: MediaQuery.withNoTextScaling(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                maxHeight: height / 3,
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  l.welcomeTitle,
                                  // As tight as two lines of words allow.
                                  style: context.text.displayLarge?.copyWith(
                                    height: max(
                                      0.9,
                                      context.text.displayLarge!.height!,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: Gap.x18),
                        Text(l.welcomeBody, style: context.text.bodyMedium),
                        if (short) ...[
                          const SizedBox(height: Gap.x18),
                          ...more,
                        ],
                      ],
                    ),
                  ),
                ),
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 180),
                    // The page asks for the height it needs, which only a
                    // positioned poster can stay out of.
                    child: const Stack(
                      clipBehavior: Clip.none,
                      children: [Positioned.fill(child: _Poster())],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: const BoxDecoration(border: Border(top: hairline)),
        child: BottomAction(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: Gap.x4),
              ActionPill(
                icon: AppIcons.diary,
                label: l.startDiary,
                onPressed: _start,
              ),
              if (!short) ...[const SizedBox(height: Gap.x9), ...more],
            ],
          ),
        ),
      ),
    );
  }
}

/// A phone with a diary in it that stands behind the buttons, and three
/// stickers that land on its edge.
class _Poster extends StatefulWidget {
  const _Poster();

  @override
  State<_Poster> createState() => _PosterState();
}

class _PosterState extends State<_Poster> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: Motion.count);

  /// One after another.
  late final _landings = [
    for (var i = 0; i < 3; i++)
      CurvedAnimation(
        parent: _c,
        curve: Interval(0.2 * i, 0.6 + 0.2 * i, curve: Motion.curve),
      ),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
    } else if (_c.isDismissed) {
      _c.forward();
    }
  }

  @override
  void dispose() {
    for (final a in _landings) {
      a.dispose();
    }
    _c.dispose();
    super.dispose();
  }

  /// A sticker comes from a little above the paper.
  Widget _land(int index, Widget child) => FadeTransition(
    opacity: _landings[index],
    child: ScaleTransition(
      scale: Tween(begin: 1.4, end: 1.0).animate(_landings[index]),
      child: child,
    ),
  );

  Widget _chip(Color color, double turn, String text, [IconData? icon]) =>
      Sticker(
        color: color,
        turn: turn,
        padding: const EdgeInsets.symmetric(
          horizontal: Gap.x18,
          vertical: Gap.x13,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: Gap.x7,
          children: [
            if (icon != null) Icon(icon, size: 21),
            Text(text, style: context.text.titleMedium),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Semantics(
      container: true,
      image: true,
      label: l.previewLabel,
      child: ExcludeSemantics(
        child: IgnorePointer(
          // It is a picture, so its text keeps its size.
          child: MediaQuery.withNoTextScaling(
            child: LayoutBuilder(
              builder: (context, box) {
                final h = box.maxHeight;
                final all = min(box.maxWidth - 2 * Gap.page, 460.0);
                final phone = (h * 0.75).clamp(160.0, all - 124);
                return Center(
                  child: SizedBox(
                    width: all,
                    height: h,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        PositionedDirectional(
                          top: Gap.x4,
                          start: all - phone,
                          end: 0,
                          bottom: 0,
                          child: const PhoneFrame(child: _TinyDiary()),
                        ),
                        PositionedDirectional(
                          end: phone - Gap.x26,
                          top: h * 0.22,
                          child: _land(
                            0,
                            _chip(Hue.pink, -7, l.previewSay, AppIcons.mic),
                          ),
                        ),
                        PositionedDirectional(
                          end: phone - Gap.x42,
                          bottom: h * 0.1,
                          child: _land(
                            1,
                            _chip(
                              Hue.yellow,
                              5,
                              l.previewSnap,
                              AppIcons.camera,
                            ),
                          ),
                        ),
                        // Beside the date, where it hides nothing.
                        PositionedDirectional(
                          end: -Gap.x9,
                          top: -Gap.x9,
                          child: _land(2, _chip(Hue.blue, 6, l.previewAdd)),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/// The upper part of a phone, standing behind what comes next. [child] is a
/// page 360 wide, made smaller.
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => ClipRect(
    child: OverflowBox(
      // Hides the lower corners.
      alignment: Alignment.topCenter,
      maxHeight: double.infinity,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(
          color: Hue.white,
          borderRadius: Radii.card,
        ),
        foregroundDecoration: const BoxDecoration(
          borderRadius: Radii.card,
          border: Border.fromBorderSide(hairline),
        ),
        child: FittedBox(
          fit: BoxFit.fitWidth,
          child: SizedBox(width: 360, child: child),
        ),
      ),
    ),
  );
}

/// The diary at lunch time, built from the parts of the real one.
class _TinyDiary extends StatelessWidget {
  const _TinyDiary();

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Padding(
      padding: const EdgeInsets.all(Gap.x26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x7,
        children: [
          Text(l.today, style: context.text.headlineLarge),
          const SizedBox(height: Gap.x9),
          Eyebrow(l.eatenToday),
          const SizedBox(height: Gap.x4),
          Text(
            '615',
            textAlign: TextAlign.center,
            style: context.text.displayMedium,
          ),
          const SizedBox(height: Gap.x7),
          const Bar(value: 615 / 2000),
          Row(
            children: [
              Expanded(
                child: Text(
                  l.kcalLeft('1,385'),
                  style: context.text.titleMedium,
                ),
              ),
              Text(
                l.goalOf('2,000'),
                style: context.text.titleMedium?.copyWith(color: Hue.ash),
              ),
            ],
          ),
          const SizedBox(height: Gap.x9),
          for (final (slot, foods, kcal) in [
            (MealSlot.breakfast, l.previewBreakfast, '217'),
            (MealSlot.lunch, l.previewLunch, '398'),
            (MealSlot.snack, null, null),
            (MealSlot.dinner, null, null),
          ])
            RowTile(
              icon: slotIcon(slot),
              title: l.slot(slot),
              note: foods,
              trailing: kcal == null
                  ? const PlusMark(Mark.plus)
                  : Text(l.kcal(kcal), style: context.text.titleMedium),
            ),
        ],
      ),
    );
  }
}
