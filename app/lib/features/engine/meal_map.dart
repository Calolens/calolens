import 'package:ai_core/ai_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/choice_card.dart';
import '../../widgets/surfaces.dart';
import 'engine_text.dart';

/// Where a step happens. The colour of a diagram never means anything else.
enum Place {
  phone(Hue.white),
  provider(Hue.info),
  you(Hue.ask);

  const Place(this.color);

  final Color color;
}

/// A sign on a circle in the colour of its place.
class PlaceDot extends StatelessWidget {
  const PlaceDot(this.icon, this.place, {super.key, this.size = Gap.x42});

  final IconData icon;
  final Place place;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: place.color,
      border: const Border.fromBorderSide(hairline),
    ),
    child: Icon(icon, size: size / 2),
  );
}

/// What the three colours mean.
class PlaceKey extends StatelessWidget {
  const PlaceKey({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Wrap(
      spacing: Gap.x18,
      runSpacing: Gap.x7,
      children: [
        for (final (p, name) in [
          (Place.phone, l.placePhone),
          (Place.provider, l.placeProvider),
          (Place.you, l.placeYou),
        ])
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: Gap.x7,
            children: [
              Container(
                width: Gap.x13,
                height: Gap.x13,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: p.color,
                  border: const Border.fromBorderSide(hairline),
                ),
              ),
              Flexible(child: Text(name, style: context.text.bodySmall)),
            ],
          ),
      ],
    );
  }
}

/// Five steps in one line, as the picture on the card that leads to the page.
class MiniMap extends StatelessWidget {
  const MiniMap({super.key});

  @override
  Widget build(BuildContext context) => _Drawn(
    builder: (context, t) => Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          child: Turned(child: CustomPaint(painter: _LinePainter(t))),
        ),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            PlaceDot(AppIcons.camera, Place.you, size: Gap.x35),
            PlaceDot(AppIcons.sparkle, Place.provider, size: Gap.x35),
            PlaceDot(AppIcons.table, Place.phone, size: Gap.x35),
            PlaceDot(AppIcons.maths, Place.phone, size: Gap.x35),
            PlaceDot(AppIcons.check, Place.you, size: Gap.x35),
          ],
        ),
      ],
    ),
  );
}

class _LinePainter extends CustomPainter {
  const _LinePainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) => canvas.drawLine(
    Offset(0, size.height / 2),
    Offset(size.width * t, size.height / 2),
    Paint()
      ..color = Hue.carbon
      ..strokeWidth = 2,
  );

  @override
  bool shouldRepaint(_LinePainter old) => old.t != t;
}

/// Draws itself once when it comes in.
class _Drawn extends StatelessWidget {
  const _Drawn({required this.builder});

  final Widget Function(BuildContext, double) builder;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: Motion.of(context, Motion.count),
    curve: Motion.curve,
    builder: (context, t, _) => builder(context, t),
  );
}

/// The whole app in one picture: what a person gives, what the phone does with
/// it, and which providers help.
class MealMap extends StatelessWidget {
  const MealMap(this.engine, this.setups, {super.key});

  final Engine engine;

  /// Only the ones that are used, in the order of the list of providers.
  final List<ProviderSetup> setups;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    List<IconData> signs(AiVendor v) => {
      for (final j in AiJob.values)
        if (engine[j]?.vendor == v) jobSign(j),
    }.toList();
    final phone = PaperCard(
      padding: const EdgeInsets.all(Gap.x18),
      child: Column(
        spacing: Gap.x13,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: Gap.x7,
            children: [
              const Icon(AppIcons.phone, size: 18),
              Flexible(
                child: Text(l.placePhone, style: context.text.titleMedium),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _node(context, AppIcons.table, l.mapTable, Place.phone),
              _node(context, AppIcons.maths, l.mapMaths, Place.phone),
              _node(context, AppIcons.lock, l.mapDiary, Place.phone),
            ],
          ),
        ],
      ),
    );
    return Semantics(
      container: true,
      label: setups.isEmpty
          ? l.mapWordsOffline
          : l.mapWords(l.names([for (final s in setups) s.name])),
      child: ExcludeSemantics(
        child: _Drawn(
          builder: (context, t) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _node(context, AppIcons.camera, l.mapPhoto, Place.you),
                  _node(context, AppIcons.mic, l.mapVoice, Place.you),
                  _node(context, AppIcons.chat, l.mapWordsIn, Place.you),
                ],
              ),
              _Wires(3, t),
              phone,
              if (setups.isNotEmpty) ...[
                _Wires(setups.length, t, bothWays: true),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: Gap.x7,
                    children: [
                      for (final s in setups)
                        Expanded(
                          child: _ProviderBox(
                            s,
                            signs(s.vendor),
                            // Four names would be too small to read.
                            named: setups.length < 4,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  static Widget _node(
    BuildContext context,
    IconData icon,
    String name,
    Place place,
  ) => Expanded(
    child: Column(
      spacing: Gap.x4,
      children: [
        PlaceDot(icon, place),
        Text(
          name,
          textAlign: TextAlign.center,
          style: context.text.bodySmall?.copyWith(color: Hue.obsidian),
        ),
      ],
    ),
  );
}

class _ProviderBox extends StatelessWidget {
  const _ProviderBox(this.setup, this.signs, {required this.named});

  final ProviderSetup setup;
  final List<IconData> signs;
  final bool named;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: Gap.x7, vertical: Gap.x13),
    decoration: const BoxDecoration(
      color: Hue.info,
      borderRadius: Radii.card,
      border: Border.fromBorderSide(hairline),
    ),
    child: Column(
      spacing: Gap.x7,
      children: [
        VendorLogo.of(setup.vendor),
        if (named)
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(setup.name, style: context.text.titleSmall),
          ),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: Gap.x7,
          runSpacing: Gap.x4,
          children: [for (final s in signs) Icon(s, size: 18)],
        ),
      ],
    ),
  );
}

/// Lines from one row of a diagram to the next, one for each of [count] equal
/// parts. [bothWays] adds the way back.
class _Wires extends StatelessWidget {
  const _Wires(this.count, this.t, {this.bothWays = false});

  final int count;
  final double t;
  final bool bothWays;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: Gap.x42,
    child: CustomPaint(painter: _WirePainter(count, t, bothWays)),
  );
}

class _WirePainter extends CustomPainter {
  const _WirePainter(this.count, this.t, this.bothWays);

  final int count;
  final double t;
  final bool bothWays;

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = Hue.carbon
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    void arrow(double x, {required bool down}) {
      const edge = Gap.x7, head = Gap.x4;
      final from = down ? edge : size.height - edge;
      final to = down ? size.height - edge : edge;
      final tip = from + (to - from) * t, back = down ? -head : head;
      canvas
        ..drawLine(Offset(x, from), Offset(x, tip), line)
        ..drawPath(
          Path()
            ..moveTo(x - head, tip + back)
            ..lineTo(x, tip)
            ..lineTo(x + head, tip + back),
          line,
        );
    }

    for (var i = 0; i < count; i++) {
      final x = size.width * (2 * i + 1) / (2 * count);
      if (bothWays) {
        arrow(x - Gap.x9, down: true);
        arrow(x + Gap.x9, down: false);
      } else {
        arrow(x, down: true);
      }
    }
  }

  @override
  bool shouldRepaint(_WirePainter old) =>
      old.t != t || old.count != count || old.bothWays != bothWays;
}

/// Where the app stops choosing by itself and asks.
class SureScale extends StatelessWidget {
  const SureScale(this.limit, {super.key});

  /// From 0 to 1.
  final double limit;

  @override
  Widget build(BuildContext context) {
    final l = context.l, share = (limit * 100).round();
    Widget part(Color color, int flex, BorderRadiusDirectional radius) =>
        Expanded(
          flex: flex,
          child: Container(
            height: Gap.x18,
            decoration: BoxDecoration(
              color: color,
              borderRadius: radius,
              border: const Border.fromBorderSide(hairline),
            ),
          ),
        );
    return Semantics(
      container: true,
      label: l.sureWords(share),
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Gap.x7,
          children: [
            Row(
              children: [
                part(
                  Hue.ask,
                  share,
                  const BorderRadiusDirectional.horizontal(
                    start: Radius.circular(9),
                  ),
                ),
                part(
                  Hue.white,
                  100 - share,
                  const BorderRadiusDirectional.horizontal(
                    end: Radius.circular(9),
                  ),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: Gap.x13,
              children: [
                Flexible(
                  child: Text(
                    l.sureBelow(share),
                    style: context.text.bodySmall,
                  ),
                ),
                Flexible(
                  child: Text(
                    l.sureAbove(share),
                    textAlign: TextAlign.end,
                    style: context.text.bodySmall,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
