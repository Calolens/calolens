import 'package:material_ui/material_ui.dart';

import '../core/text.dart';
import 'common.dart';

/// Stands in for a page that could not read what it shows. The way on is at
/// the bottom, and the page keeps it while it tries again.
class NotOpened extends StatefulWidget {
  const NotOpened({
    required this.title,
    required this.problem,
    required this.retry,
    super.key,
  });

  final String title;
  final String problem;

  /// Reads it again. The page behind takes over when that works.
  final Future<void> Function() retry;

  @override
  State<NotOpened> createState() => _NotOpenedState();
}

class _NotOpenedState extends State<NotOpened> {
  int _tries = 1;
  bool _busy = false;

  Future<void> _retry() async {
    setState(() => _busy = true);
    try {
      await widget.retry();
    } on Object {
      if (!mounted) return;
      setState(() {
        _tries++;
        _busy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return AppPage(
      title: widget.title,
      action: FilledButton(
        onPressed: _busy ? null : _retry,
        child: BusyLabel(l.tryAgain, busy: _busy),
      ),
      children: [
        Semantics(
          liveRegion: true,
          child: AskBox.problem(l.again(_tries, widget.problem)),
        ),
      ],
    );
  }
}
