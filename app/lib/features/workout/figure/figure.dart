import 'package:material_ui/material_ui.dart';
import 'package:training_core/training_core.dart';

import '../../../core/icons.dart';
import '../../../core/motion.dart';
import '../../../core/text.dart';
import '../../../core/theme.dart';
import '../../../widgets/surfaces.dart';
import '../workout_text.dart';
import 'move.dart';
import 'moves.dart';
import 'painter.dart';

/// The small still picture of an exercise. A tap on it shows how it is done.
/// An exercise that the user made has the sign for training.
class ExerciseFigure extends StatelessWidget {
  const ExerciseFigure(
    this.exercise, {
    required this.onTap,
    super.key,
    this.color = Hue.white,
  });

  static const size = 48.0;

  final Exercise exercise;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final move = moveOf(exercise.id);
    if (move == null) {
      return const SizedBox.square(
        dimension: size,
        child: Icon(AppIcons.protein),
      );
    }
    return Semantics(
      container: true,
      button: true,
      label: context.l.howToDo(exercise.name),
      child: Pressable(
        color: color,
        borderRadius: Radii.tag,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(Gap.x4),
          child: RepaintBoundary(
            child: CustomPaint(
              size: const Size.square(size - Gap.x4 * 2),
              painter: FigurePainter(
                move: move,
                pose: move.stillPose,
                main: exercise.main,
                helping: exercise.helping,
                room: stillBoundsOf(move),
                line: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The large picture. It repeats the exercise until a tap stops it. When the
/// phone asks for less motion, start and end stand side by side.
class MovingFigure extends StatefulWidget {
  const MovingFigure(this.exercise, this.move, {super.key});

  final Exercise exercise;
  final Move move;

  @override
  State<MovingFigure> createState() => _MovingFigureState();
}

class _MovingFigureState extends State<MovingFigure>
    with SingleTickerProviderStateMixin {
  late final _time = AnimationController(
    vsync: this,
    duration: widget.move.length,
  )..addStatusListener(_ended);
  bool _stopped = false;

  /// The hint for the tap changes when a movement that plays once is over.
  void _ended(AnimationStatus status) {
    if (widget.move.once && mounted) setState(() {});
  }

  /// A position that is held is taken once.
  void _play() => widget.move.once ? _time.forward(from: 0) : _time.repeat();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _time.stop();
    } else if (!_stopped && !_time.isAnimating && _time.value == 0) {
      _play();
    }
  }

  @override
  void dispose() {
    _time.dispose();
    super.dispose();
  }

  void _toggle() {
    Feel.select();
    if (widget.move.once && _time.isCompleted) return _play();
    setState(() => _stopped = !_stopped);
    if (_stopped) {
      _time.stop();
    } else if (widget.move.once) {
      _time.forward();
    } else {
      _time.repeat();
    }
  }

  CustomPainter _painter(double t) => FigurePainter(
    move: widget.move,
    pose: widget.move.at(t),
    main: widget.exercise.main,
    helping: widget.exercise.helping,
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l, e = widget.exercise;
    final still = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      container: true,
      image: true,
      button: !still,
      label: l.figureOf(e.name, l.muscles(e)),
      onTapHint: still
          ? null
          : (_stopped || _time.isCompleted ? l.playFigure : l.stopFigure),
      child: still ? _sideBySide(context) : _moving(),
    );
  }

  Widget _moving() => Pressable(
    color: Hue.plaster,
    borderRadius: Radii.card,
    onTap: _toggle,
    child: Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(Gap.x18),
          child: AspectRatio(
            aspectRatio: 1.3,
            child: RepaintBoundary(
              child: AnimatedBuilder(
                animation: _time,
                builder: (_, _) => CustomPaint(painter: _painter(_time.value)),
              ),
            ),
          ),
        ),
        PositionedDirectional(
          end: Gap.x13,
          bottom: Gap.x13,
          child: AnimatedOpacity(
            opacity: _stopped ? 1 : 0,
            duration: Motion.quick,
            child: const Icon(AppIcons.play),
          ),
        ),
      ],
    ),
  );

  Widget _sideBySide(BuildContext context) {
    final l = context.l, move = widget.move, moments = move.moments;
    final across = moments.length > 2 ? 3 : 2;
    // The drawings are never mirrored, but time runs with the language.
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, room) => Wrap(
          spacing: Gap.x9,
          runSpacing: Gap.x9,
          children: [
            for (final (i, t) in moments.indexed)
              SizedBox(
                width: ((room.maxWidth - Gap.x9 * (across - 1)) / across)
                    .floorToDouble(),
                child: Column(
                  spacing: Gap.x7,
                  children: [
                    DecoratedBox(
                      decoration: const BoxDecoration(
                        color: Hue.plaster,
                        borderRadius: Radii.card,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(across > 2 ? Gap.x7 : Gap.x13),
                        child: AspectRatio(
                          aspectRatio: 1,
                          child: CustomPaint(painter: _painter(t)),
                        ),
                      ),
                    ),
                    Text(
                      !move.twoEnds
                          ? '${i + 1}'
                          : i == 0
                          ? l.figureStart
                          : l.figureEnd,
                      style: context.text.bodySmall,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
