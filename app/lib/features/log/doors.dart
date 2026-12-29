import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import 'log_actions.dart';

/// Opens what was asked for outside the app: a way to log from the app icon,
/// or a photo that another app shared. Before the start pages are finished it
/// waits for their end.
class Doors extends ConsumerStatefulWidget {
  const Doors({required this.router, required this.child, super.key});

  final GoRouter router;
  final Widget child;

  @override
  ConsumerState<Doors> createState() => _DoorsState();
}

class _DoorsState extends ConsumerState<Doors> {
  static const _phone = MethodChannel('app.calolens/phone');

  @override
  void initState() {
    super.initState();
    _phone.setMethodCallHandler((call) async {
      // The page stays open for as long as it is used, so nobody waits for it.
      if (call.method == 'opened') _take().ignore();
    });
    _take().ignore();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The names that show when the icon is held, again in another language.
    final l = context.l;
    _call<void>('setWays', {
      LogWay.photo.name: l.logPhoto,
      LogWay.speak.name: l.logSpeak,
      LogWay.scan.name: l.logScan,
    });
  }

  @override
  void dispose() {
    _phone.setMethodCallHandler(null);
    super.dispose();
  }

  Future<T?> _call<T>(String method, [Object? what]) async {
    try {
      return await _phone.invokeMethod<T>(method, what);
    } on MissingPluginException {
      // Not on this kind of phone.
      return null;
    } on PlatformException {
      return null;
    }
  }

  Future<void> _take() async {
    if (!ref.read(settingsProvider).onboarded) return;
    final asked = await _call<Map<Object?, Object?>>('takeOpened');
    if (asked == null) return;
    // The first page has to be there. This also asks for a frame.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    final router = widget.router..go('/');
    ref.read(selectedDayProvider.notifier).today();
    await WidgetsBinding.instance.endOfFrame;
    final page = router.routerDelegate.navigatorKey.currentContext;
    if (!mounted || page == null || !page.mounted) return;
    final slot = MealSlot.at(ref.read(clockProvider)());
    if (asked['photo'] case final String path) {
      await router.push<void>('/photo?slot=${slot.name}', extra: XFile(path));
    } else if (LogWay.values.asNameMap()[asked['way']] case final way?) {
      await startLog(page, ref, slot, way);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(settingsProvider.select((s) => s.onboarded), (_, done) {
      if (done) _take().ignore();
    });
    return widget.child;
  }
}
