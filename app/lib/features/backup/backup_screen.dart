import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/state.dart';
import '../../core/temp_files.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import 'backup.dart';

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  final _pass = TextEditingController();
  final _again = TextEditingController();
  bool _busy = false, _show = false;
  String? _message;

  @override
  void dispose() {
    _pass.dispose();
    _again.dispose();
    super.dispose();
  }

  Future<void> _run(Future<String?> Function() work) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _message = null;
    });
    String? message;
    final l = context.l;
    try {
      message = await work();
    } on BackupException catch (e) {
      message = switch (e.kind) {
        BackupProblem.notABackup => l.backupNotABackup,
        BackupProblem.tooNew => l.backupTooNew,
        BackupProblem.wrongPassphrase => l.backupWrongPassphrase,
        BackupProblem.damaged => l.backupDamaged,
      };
    } on Exception {
      message = l.backupFailed;
    }
    if (mounted) {
      setState(() {
        _busy = false;
        _message = message;
      });
    }
  }

  Future<void> _create() => _run(() async {
    final l = context.l;
    if (_pass.text.length < minPassphrase) {
      return l.passphraseShort(minPassphrase);
    }
    if (_pass.text != _again.text) return l.passphraseMismatch;
    final bytes = await BackupService(ref.read(databaseProvider))
        .create(_pass.text);
    final saved = await FilePicker.saveFile(
      fileName: 'calolens-${dayKey(DateTime.now())}.calolens',
      bytes: bytes,
    );
    return saved == null ? null : l.backupSaved;
  });

  Future<void> _restore() => _run(() async {
    final l = context.l;
    if (_pass.text.isEmpty) return l.passphraseNeeded;
    final file = await FilePicker.pickFile();
    if (file == null) return null;
    final bytes = await file.readAsBytes();
    await clearTemporaryFiles();
    final r = await BackupService(ref.read(databaseProvider))
        .restore(bytes, _pass.text);
    await ref.read(settingsProvider.notifier).reload();
    return l.backupRestored(r.meals, r.foods);
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return AppPage(
      title: l.backupTitle,
      action: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          FilledButton(
            onPressed: _busy ? null : _create,
            child: BusyLabel(l.createBackup, busy: _busy),
          ),
          OutlinedButton(
            onPressed: _busy ? null : _restore,
            child: Text(l.restoreBackup),
          ),
        ],
      ),
      children: [
        Text(l.backupIntro, style: context.text.bodyMedium),
        const SizedBox(height: 20),
        TextField(
          controller: _pass,
          obscureText: !_show,
          autocorrect: false,
          enableSuggestions: false,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            labelText: l.passphrase,
            suffixIcon: IconButton(
              tooltip: _show ? l.hidePassphrase : l.showPassphrase,
              onPressed: () => setState(() => _show = !_show),
              icon: Icon(
                _show
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _again,
          obscureText: !_show,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(labelText: l.passphraseAgain),
        ),
        const SizedBox(height: 16),
        AskBox(child: Text(l.passphraseWarning)),
        if (_message != null) ...[
          const SizedBox(height: 16),
          Semantics(
            liveRegion: true,
            child: Text(
              _message!,
              textAlign: TextAlign.center,
              style: context.text.titleSmall,
            ),
          ),
        ],
      ],
    );
  }
}
