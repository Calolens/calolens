import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/text.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';

/// Stands in for [value] until it is there. The data comes from the phone in a
/// blink, so the wait is only shown when it is longer. A problem comes in anew
/// after every try, so that a second failure is seen and heard too.
class Waiting extends StatefulWidget {
  const Waiting(
    this.value, {
    required this.problem,
    required this.onRetry,
    super.key,
    this.lines = 3,
  });

  final AsyncValue<Object?> value;
  final String problem;
  final VoidCallback onRetry;
  final int lines;

  @override
  State<Waiting> createState() => _WaitingState();
}

class _WaitingState extends State<Waiting> {
  int _tries = 1;

  @override
  Widget build(BuildContext context) =>
      widget.value.hasError && !widget.value.isLoading
      ? Appear(
          key: ValueKey(_tries),
          child: Semantics(
            liveRegion: true,
            child: AskBox.problem(
              context.l.again(_tries, widget.problem),
              actions: [
                FilledButton(
                  onPressed: () {
                    setState(() => _tries++);
                    widget.onRetry();
                  },
                  child: Text(context.l.tryAgain),
                ),
              ],
            ),
          ),
        )
      : Appear(
          key: const ValueKey('wait'),
          index: 8,
          child: TextShimmer(lines: widget.lines),
        );
}
