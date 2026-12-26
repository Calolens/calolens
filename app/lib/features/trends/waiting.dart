import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/text.dart';
import '../../widgets/common.dart';
import '../../widgets/surfaces.dart';

/// Stands in for [value] until it is there. The data comes from the phone in a
/// blink, so the wait is only shown when it is longer. A problem comes in anew
/// after every try, so that a second failure is seen and heard too.
class Waiting extends StatelessWidget {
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
  Widget build(BuildContext context) => value.hasError && !value.isLoading
      ? Appear(
          key: const ValueKey('problem'),
          child: Semantics(
            liveRegion: true,
            child: AskBox.problem(
              problem,
              actions: [
                FilledButton(
                  onPressed: onRetry,
                  child: Text(context.l.tryAgain),
                ),
              ],
            ),
          ),
        )
      : Appear(
          key: const ValueKey('wait'),
          index: 8,
          child: TextShimmer(lines: lines),
        );
}
