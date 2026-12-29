import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../core/icons.dart';
import '../core/motion.dart';
import '../core/settings.dart';
import '../core/state.dart';
import '../core/text.dart';
import '../core/theme.dart';
import 'controls.dart';
import 'pill_label.dart';
import 'signed_line.dart';
import 'surfaces.dart';
import 'whole_words.dart';
import 'grow.dart';

/// Page padding that also keeps lines readable on tablets.
class PageBody extends StatelessWidget {
  const PageBody({
    required this.children,
    super.key,
    this.controller,
    this.top = Gap.x7,
    this.whole = false,
  });

  final List<Widget> children;

  /// Lays out every part at once. For a short page with a `HoldBelow`.
  final bool whole;
  final ScrollController? controller;
  final double top;

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.fromLTRB(
      Gap.page,
      top,
      Gap.page,
      Gap.x31 + MediaQuery.paddingOf(context).bottom,
    );
    const keyboard = ScrollViewKeyboardDismissBehavior.onDrag;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: whole
            ? SingleChildScrollView(
                controller: controller,
                physics: const AlwaysScrollableScrollPhysics(),
                keyboardDismissBehavior: keyboard,
                padding: padding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              )
            : ListView(
                controller: controller,
                keyboardDismissBehavior: keyboard,
                padding: padding,
                children: children,
              ),
      ),
    );
  }
}

/// A page with hundreds of rows, which are drawn as they come into view.
class LongList extends StatelessWidget {
  const LongList({
    required this.count,
    required this.builder,
    super.key,
    this.top = Gap.x18,
  });

  final int count;
  final IndexedWidgetBuilder builder;
  final double top;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 600),
      child: ListView.builder(
        padding: EdgeInsets.fromLTRB(
          Gap.page,
          top,
          Gap.page,
          Gap.x31 + MediaQuery.paddingOf(context).bottom,
        ),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        itemCount: count,
        itemBuilder: builder,
      ),
    ),
  );
}

/// The nutrients people chose to see, in one line. What the data does not have
/// is left out.
class ExtrasLine extends ConsumerWidget {
  const ExtrasLine(this.n, {super.key, this.top = Gap.x11});

  final Nutrients n;
  final double top;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final shown = ref.watch(settingsProvider.select((s) => s.nutrients));
    final known = [
      for (final e in Extra.values)
        if (shown.contains(e))
          if (e.of(n) case final v?) '${l.extra(e)} ${l.extraAmount(e, v)}',
    ];
    return known.isEmpty
        ? const SizedBox.shrink()
        : Padding(
            padding: EdgeInsets.only(top: top),
            child: Text(l.list(known), style: context.text.bodySmall),
          );
  }
}

/// A screen above the tabs: a round back button, a title, and the main action
/// always in reach at the bottom, above the keyboard too.
class AppPage extends StatefulWidget {
  const AppPage({
    required this.title,
    super.key,
    this.icon,
    this.children = const [],
    this.body,
    this.actions = const [],
    this.action,
    this.note,
  });

  final String title;

  /// Before the title, for a page about one provider.
  final IconData? icon;
  final List<Widget> children;

  /// Used in place of [children] when the page scrolls by itself.
  final Widget? body;
  final List<Widget> actions;

  /// The main button.
  final Widget? action;

  /// A short line under the main button.
  final String? note;

  @override
  State<AppPage> createState() => _AppPageState();
}

class _AppPageState extends State<AppPage> {
  /// Asked once, because the answer changes while the page leaves.
  late final _back = Navigator.canPop(context);

  @override
  Widget build(BuildContext context) {
    // On a tablet the buttons stand above the edges of the page.
    final side =
        Gap.page + math.max(0.0, (MediaQuery.sizeOf(context).width - 600) / 2);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: side + CircleButton.area,
        leading: _back
            ? const Align(
                alignment: AlignmentDirectional.centerEnd,
                widthFactor: 1,
                child: Padding(
                  padding: EdgeInsetsDirectional.only(end: CircleButton.inset),
                  child: BackCircle(),
                ),
              )
            : null,
        // Smaller in place of cut, when it does not fit beside the button.
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            spacing: Gap.x9,
            children: [
              if (widget.icon != null) Icon(widget.icon),
              Text(widget.title, maxLines: 1),
            ],
          ),
        ),
        actions: [
          ...widget.actions,
          SizedBox(width: side - CircleButton.inset),
        ],
      ),
      body: NavShade(child: widget.body ?? PageBody(children: widget.children)),
      bottomNavigationBar: widget.action == null
          ? null
          : BottomAction(note: widget.note, child: widget.action!),
    );
  }
}

/// Ends a page above the phone's own navigation buttons.
class NavShade extends StatelessWidget {
  const NavShade({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      child,
      Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        height: MediaQuery.paddingOf(context).bottom,
        child: const IgnorePointer(child: ColoredBox(color: Hue.paper)),
      ),
    ],
  );
}

class BackCircle extends StatelessWidget {
  const BackCircle({super.key});

  @override
  Widget build(BuildContext context) => CircleButton(
    icon: AppIcons.back,
    label: MaterialLocalizations.of(context).backButtonTooltip,
    onTap: () => Navigator.maybePop(context),
  );
}

/// The place for the main button. It moves up with the keyboard.
class BottomAction extends StatelessWidget {
  const BottomAction({required this.child, super.key, this.note});

  final Widget child;
  final String? note;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: DecoratedBox(
      decoration: const BoxDecoration(
        color: Hue.paper,
        border: Border(top: hairline),
      ),
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                Gap.page,
                Gap.x9,
                Gap.page,
                Gap.x13,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  child,
                  if (note != null)
                    Padding(
                      padding: const EdgeInsets.only(top: Gap.x7),
                      child: Text(
                        note!,
                        textAlign: TextAlign.center,
                        style: context.text.bodySmall,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Keeps the label's place while the button is busy.
class BusyLabel extends StatelessWidget {
  const BusyLabel(this.label, {required this.busy, super.key, this.share});

  final String label;
  final bool busy;

  /// How much is done, from 0 to 1, when that is known.
  final double? share;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    spacing: Gap.x9,
    children: [
      if (busy)
        SizedBox.square(
          dimension: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Hue.ash,
            value: share,
          ),
        ),
      Flexible(child: Text(label)),
    ],
  );
}

/// Shows its child only while numbers are visible.
class WithNumbers extends ConsumerWidget {
  const WithNumbers({required this.child, super.key, this.instead});

  final Widget child;
  final Widget? instead;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ref.watch(settingsProvider.select((s) => s.hideNumbers))
      ? instead ?? const SizedBox.shrink()
      : child;
}

/// A number that counts to its new value. Screen readers get the end value.
class CountTo extends StatelessWidget {
  const CountTo(this.value, {required this.format, super.key, this.style});

  final double value;
  final String Function(double) format;
  final TextStyle? style;

  /// The width of a number does not change while it counts.
  static TextStyle? figures(TextStyle? style) =>
      style?.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);

  @override
  Widget build(BuildContext context) => Semantics(
    label: format(value),
    excludeSemantics: true,
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: value),
      duration: Motion.of(context, Motion.count),
      curve: Motion.curve,
      builder: (_, v, _) => Text(
        format(v),
        // A number and its unit, also in a page from right to left.
        textDirection: TextDirection.ltr,
        maxLines: 1,
        style: figures(style ?? context.text.titleMedium),
      ),
    ),
  );
}

/// The small text above a display number or headline. It says what the big
/// thing means.
class Eyebrow extends StatelessWidget {
  const Eyebrow(
    this.text, {
    super.key,
    this.icon,
    this.align = TextAlign.center,
  });

  final String text;

  /// What the number counts. Left out when the words need the room.
  final IconData? icon;
  final TextAlign align;

  @override
  Widget build(BuildContext context) {
    final style = context.text.titleMedium;
    if (icon == null) return Text(text, textAlign: align, style: style);
    return DefaultTextStyle.merge(style: style, child: PillLabel(icon, text));
  }
}

/// The one giant thing on a page. It fills the width of the phone, up to
/// 153 px, and never breaks a line. A number has the size of its end value from
/// the start, so that the page below stays still while it counts.
class Display extends StatelessWidget {
  const Display(this.text, {super.key, this.alignment = Alignment.center})
    : value = null,
      format = null;

  const Display.number(
    double this.value, {
    required String Function(double) this.format,
    super.key,
    this.alignment = Alignment.center,
  }) : text = '';

  final String text;
  final double? value;
  final String Function(double)? format;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) => MediaQuery.withNoTextScaling(
    child: value == null
        ? _fit(Text(text, maxLines: 1, style: context.text.displayLarge))
        : Grow(
            clip: Clip.none,
            child: Builder(builder: _number),
          ),
  );

  Widget _number(BuildContext context) {
    final style = numberText.displayLarge;
    return _fit(
      SizedBox.fromSize(
        size: textSize(context, format!(value!), CountTo.figures(style)!),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: alignment,
          child: CountTo(value!, format: format!, style: style),
        ),
      ),
    );
  }

  Widget _fit(Widget child) => SizedBox(
    width: double.infinity,
    child: FittedBox(fit: BoxFit.scaleDown, alignment: alignment, child: child),
  );
}

/// The name of a group of rows or cards.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.action, this.top = Gap.x42});

  final String title;
  final Widget? action;
  final double top;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(0, top, 0, Gap.x13),
    // With large text the action goes below in place of breaking the title.
    child: action != null && context.largeText
        ? Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: Gap.x13,
            runSpacing: Gap.x9,
            children: [_title(context), action!],
          )
        : Row(
            children: [
              Expanded(child: _title(context)),
              ?action,
            ],
          ),
  );

  Widget _title(BuildContext context) => Semantics(
    header: true,
    child: WholeWords(title, style: context.text.headlineSmall),
  );
}

/// Something the app says in between: a question to answer (yellow), a
/// problem (pink) or something good to know (blue).
class AskBox extends StatelessWidget {
  const AskBox({required this.child, super.key, this.color = Hue.ask});

  /// A problem, with a sign in front so that colour is not the only hint. The
  /// first of [actions] is the best next step, a black pill. Others are ghost
  /// pills.
  AskBox.problem(String text, {super.key, List<Widget> actions = const []})
    : color = Hue.problem,
      child = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x9,
        children: [
          SignedLine(AppIcons.warning, text),
          if (actions.isNotEmpty) const SizedBox(height: Gap.x4),
          ...actions,
        ],
      );

  AskBox.info(String text, {super.key})
    : color = Hue.info,
      child = SignedLine(AppIcons.info, text);

  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: Sticker(
      color: color,
      child: DefaultTextStyle.merge(
        style: context.text.bodyMedium,
        child: child,
      ),
    ),
  );
}

/// Protein, carbs and fat as three glasses that fill towards the goal. Without
/// a goal they show how the energy is shared between the three, and say so.
class MacroRow extends StatelessWidget {
  const MacroRow(
    this.n, {
    super.key,
    this.goal,
    this.explains = true,
    this.onTap,
  });

  /// Changes the amounts, where that is possible.
  final VoidCallback? onTap;

  final Nutrients n;

  /// Protein, carbs and fat targets in grams.
  final (double, double, double)? goal;

  /// False where the page itself says how the energy is shared.
  final bool explains;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    // Three share the width, so large words take some of the padding.
    final edge = context.largeText ? Gap.x13 : Gap.x18;
    final energy = n.protein * 4 + n.carbs * 4 + n.fat * 9;
    final all = [
      (Macro.protein, n.protein, goal?.$1, 4),
      (Macro.carbs, n.carbs, goal?.$2, 4),
      (Macro.fat, n.fat, goal?.$3, 9),
    ];
    final glasses = LayoutBuilder(
      builder: (context, box) {
        final room = (box.maxWidth - 2 * Gap.x9) / 3 - 2 * edge;
        TextStyle fit(Iterable<String> texts, TextStyle style) =>
            style.apply(fontSizeFactor: sharedFit(context, texts, style, room));
        final names = fit(
          all.map((m) => l.macro(m.$1)),
          context.text.labelMedium!,
        );
        final values = fit(
          all.map((m) => _grams(m.$2)),
          CountTo.figures(context.text.headlineSmall)!,
        );
        final goals = fit([
          for (final m in all)
            if (m.$3 case final g?) l.ofGrams(fmt(g)),
        ], context.text.bodySmall!.copyWith(color: Hue.obsidian));
        // The three stay equally tall, whatever their numbers.
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Gap.x9,
            children: [
              for (final (macro, value, target, perGram) in all)
                Expanded(
                  child: _tap(
                    context,
                    LevelSticker(
                      level: target != null && target > 0
                          ? value / target
                          : energy <= 0
                          ? 0
                          : value * perGram / energy,
                      color: macro.color,
                      padding: edge,
                      children: [
                        Icon(macro.icon),
                        const SizedBox(height: Gap.x4),
                        Text(l.macro(macro), maxLines: 1, style: names),
                        const SizedBox(height: Gap.x9),
                        // Room for a longer number on the way to a shorter one.
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: CountTo(value, format: _grams, style: values),
                        ),
                        if (target != null)
                          Text(
                            l.ofGrams(fmt(target)),
                            maxLines: 1,
                            style: goals,
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x9,
      children: [
        // For the same reason their text grows only a little.
        MediaQuery.withClampedTextScaling(maxScaleFactor: 1.1, child: glasses),
        if (explains && goal == null && energy > 0)
          Text(l.macroShare, style: context.text.bodySmall),
      ],
    );
  }

  Widget _tap(BuildContext context, Widget glass) => onTap == null
      ? glass
      : MergeSemantics(
          child: Semantics(
            button: true,
            onTapHint: context.l.changeAmount,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                Feel.press();
                onTap!();
              },
              child: glass,
            ),
          ),
        );

  static String _grams(double v) => '${fmtGrams(v)} g';
}

/// A card that fills from the bottom, like a glass.
class LevelSticker extends StatelessWidget {
  const LevelSticker({
    required this.level,
    required this.color,
    required this.children,
    super.key,
    this.padding = Gap.x18,
  });

  /// How full, from 0 to 1. More than 1 is full.
  final double level;
  final Color color;
  final List<Widget> children;
  final double padding;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Container(
      constraints: const BoxConstraints(minHeight: Gap.x105),
      foregroundDecoration: const BoxDecoration(
        borderRadius: Radii.card,
        border: Border.fromBorderSide(hairline),
      ),
      decoration: const BoxDecoration(
        color: Hue.white,
        borderRadius: Radii.card,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: level.clamp(0, 1).toDouble()),
              duration: Motion.of(context, Motion.count),
              curve: Motion.curve,
              builder: (_, v, _) => FractionallySizedBox(
                alignment: Alignment.bottomCenter,
                heightFactor: v,
                child: ColoredBox(color: color),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: children,
            ),
          ),
        ],
      ),
    ),
  );
}

/// A thick outlined track that fills to [value]. Black, so that green stays
/// free for the one action.
class Bar extends StatelessWidget {
  const Bar({
    required this.value,
    super.key,
    this.color = Hue.carbon,
    this.height = 18,
  });

  final double value;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) => Container(
    height: height,
    clipBehavior: Clip.antiAlias,
    decoration: const BoxDecoration(
      color: Hue.white,
      borderRadius: Radii.button,
    ),
    foregroundDecoration: const BoxDecoration(
      borderRadius: Radii.button,
      border: Border.fromBorderSide(hairline),
    ),
    alignment: AlignmentDirectional.centerStart,
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: value.clamp(0, 1).toDouble()),
      duration: Motion.of(context, Motion.count),
      curve: Motion.curve,
      builder: (_, v, _) => FractionallySizedBox(
        widthFactor: v,
        heightFactor: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(color: color, borderRadius: Radii.button),
        ),
      ),
    ),
  );
}

/// Says what just happened. The message belongs to the page it is shown on and
/// goes when that page does. With a screen reader an undo waits to be reached.
/// True when the person has left the page of [s], which can still be sliding
/// away. An answer that arrives late must then not open or close anything.
bool leftPage(State s) =>
    !s.mounted || !(ModalRoute.of(s.context)?.isActive ?? true);

/// The button of a message, in the size of its text.
class MessageAction extends SnackBarAction {
  const MessageAction({
    required super.label,
    required super.onPressed,
    super.key,
  });

  @override
  State<SnackBarAction> createState() => _MessageActionState();
}

class _MessageActionState extends State<SnackBarAction> {
  var _used = false;

  void _tap() {
    if (_used) return;
    _used = true;
    widget.onPressed();
    Feel.back();
    ScaffoldMessenger.of(context)
        .hideCurrentSnackBar(reason: SnackBarClosedReason.action);
  }

  @override
  Widget build(BuildContext context) => TextButton(
    style: TextButton.styleFrom(
      backgroundColor: Hue.white,
      foregroundColor: Hue.obsidian,
      textStyle: context.text.bodyMedium,
      // Black stays above and below it. The touch area is 48 all the same.
      minimumSize: const Size(48, 40),
      tapTargetSize: MaterialTapTargetSize.padded,
    ),
    onPressed: _tap,
    child: Text(widget.label),
  );
}

///
/// [onGone] is called when the message leaves without its action.
void showMessage(
  BuildContext context,
  String text, {
  MessageAction? action,
  VoidCallback? onGone,
}) {
  PageMessages._fresh = true;
  WidgetsBinding.instance.addPostFrameCallback(
    (_) => PageMessages._fresh = false,
  );
  // Also those that wait: only the last message counts.
  final messages = ScaffoldMessenger.of(context)..clearSnackBars();
  final shown = messages.showSnackBar(
    SnackBar(
      content: Text(text),
      action: action,
      // The button stays beside the text at every text size.
      actionOverflowThreshold: 1,
      persist: action != null && MediaQuery.accessibleNavigationOf(context),
      // Longer when there is something to decide.
      duration: Duration(seconds: action == null ? 4 : 7),
    ),
  );
  if (onGone != null) {
    shown.closed.then((why) {
      if (why != SnackBarClosedReason.action) onGone();
    }).ignore();
  }
}

void hideMessage(BuildContext context) =>
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

/// Takes a message away when another page opens or its own page closes. One
/// that is shown together with the change belongs to the page that follows.
class PageMessages extends NavigatorObserver {
  static bool _fresh = false;

  void _changed(Route<Object?>? route) {
    if (_fresh || route is! PageRoute) return;
    // Pages can change in the middle of a build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_fresh || navigator == null) return;
      ScaffoldMessenger.maybeOf(navigator!.context)?.hideCurrentSnackBar();
    });
  }

  @override
  void didPush(Route<Object?> route, _) => _changed(route);
  @override
  void didPop(Route<Object?> route, _) => _changed(route);
  @override
  void didRemove(Route<Object?> route, _) => _changed(route);
  @override
  void didReplace({Route<Object?>? newRoute, Route<Object?>? oldRoute}) =>
      _changed(newRoute);
}

/// A question before something that cannot be undone. The two buttons stand one
/// below the other, so that long words fit on every phone.
Future<bool> confirm(
  BuildContext context, {
  required String title,
  required String body,
  required String action,
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => Dialog(
        child: SingleChildScrollView(
          padding: Gap.card,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                namesRoute: true,
                child: Text(title, style: c.text.headlineSmall),
              ),
              const SizedBox(height: Gap.x13),
              Text(body, style: c.text.bodyMedium),
              const SizedBox(height: Gap.x26),
              FilledButton(
                onPressed: () => Navigator.pop(c, true),
                child: Text(action),
              ),
              const SizedBox(height: Gap.x9),
              OutlinedButton(
                onPressed: () => Navigator.pop(c, false),
                child: Text(c.l.cancel),
              ),
            ],
          ),
        ),
      ),
    ) ??
    false;
