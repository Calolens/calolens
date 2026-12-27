import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/temp_files.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/signed_line.dart';
import 'backup.dart';
import '../../widgets/grow.dart';

/// What a page that was left in the middle of its work leaves to the next one:
/// its side, the chosen file, what is wrong and how often it was tried.
typedef _Left = ({
  bool restoring,
  (String, Uint8List)? file,
  String? passProblem,
  String? problem,
  (String, int) tried,
});

/// Saves the diary to one locked file, or reads such a file back.
class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  final _pass = TextEditingController();
  final _again = TextEditingController();
  final _passFocus = FocusNode();
  final _againFocus = FocusNode();
  bool _restoring = false, _busy = false, _show = false;

  /// The chosen backup: its name and content.
  (String, Uint8List)? _file;

  /// What is wrong with a field, and what went wrong with the file.
  String? _passProblem, _againProblem, _problem;

  /// The last thing that failed, and how many times in a row.
  (String, int) _tried = ('', 0);
  bool _opened = false;

  /// Shown in place of the form when the work is done.
  _Success? _done;

  /// True when this phone has no diary yet and takes the settings too.
  bool _fresh = false;
  final _top = GlobalKey();

  @override
  void initState() {
    super.initState();
    BackupService(ref.read(databaseProvider)).isNew().then((v) {
      if (mounted) setState(() => _fresh = v);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_opened) return;
    _opened = true;
    if (GoRouterState.of(context).extra case final _Left left) {
      _restoring = left.restoring;
      _file = left.file;
      _passProblem = left.passProblem;
      _problem = left.problem;
      _tried = left.tried;
      if (_passProblem != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _passFocus.requestFocus();
        });
      }
    }
  }

  @override
  void dispose() {
    _pass.dispose();
    _again.dispose();
    _passFocus.dispose();
    _againFocus.dispose();
    super.dispose();
  }

  void _clearProblems() => _passProblem = _againProblem = _problem = null;

  /// [failed] is shown when nothing better is known. [left] is told on the
  /// page behind when this one was left: that it worked, or that it did not.
  Future<void> _run(
    Future<_Success?> Function() work, {
    required String failed,
    (String, String)? left,
  }) async {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _busy = true;
      _clearProblems();
    });
    final l = context.l, router = GoRouter.of(context);
    final navigator = Navigator.of(context);
    _Success? done;
    String? problem;
    var wrong = false;
    try {
      done = await work();
    } on BackupException catch (e) {
      wrong = e.kind == BackupProblem.wrongPassphrase;
      problem = switch (e.kind) {
        BackupProblem.notABackup => l.backupNotABackup,
        BackupProblem.tooNew => l.backupTooNew,
        BackupProblem.wrongPassphrase => l.backupWrongPassphrase,
        BackupProblem.damaged => l.backupDamaged,
      };
      // Another file is needed. The passphrase can stay.
      if (!wrong) _file = null;
    } on Object {
      problem = failed;
    }
    if (problem == null) {
      _tried = ('', 0);
    } else {
      _tried = (failed, _tried.$1 == failed ? _tried.$2 + 1 : 1);
      problem = l.again(_tried.$2, problem);
    }
    if (leftPage(this)) {
      if (left == null || !navigator.mounted) return;
      if (done != null) return showMessage(navigator.context, left.$1);
      final _Left rest = (
        restoring: _restoring,
        file: _file,
        passProblem: wrong ? problem : null,
        problem: wrong ? null : problem,
        tried: _tried,
      );
      return showMessage(
        navigator.context,
        left.$2,
        action: MessageAction(
          label: l.openAgain,
          onPressed: () => router.push('/backup', extra: rest),
        ),
      );
    }
    if (done != null) Feel.success();
    if (problem != null) Feel.stop();
    setState(() {
      _busy = false;
      _done = done;
      wrong ? _passProblem = problem : _problem = problem;
    });
    if (wrong) _passFocus.requestFocus();
    if (_problem != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final top = _top.currentContext;
        if (top == null) return;
        Scrollable.ensureVisible(
          top,
          duration: Motion.of(top, Motion.move),
          curve: Motion.curve,
        );
      });
    }
  }

  void _create() {
    final l = context.l;
    final short = _pass.text.length < minPassphrase;
    final different = !short && !_show && _pass.text != _again.text;
    if (short || different) {
      setState(() {
        _clearProblems();
        if (short) _passProblem = l.passphraseShort(minPassphrase);
        if (different) {
          _againProblem = _again.text.isEmpty
              ? l.passphraseRepeat
              : l.passphraseMismatch;
        }
      });
      (short ? _passFocus : _againFocus).requestFocus();
      return;
    }
    _run(
      () async {
        final bytes = await BackupService(ref.read(databaseProvider))
            .create(_pass.text);
        if (leftPage(this)) return null;
        final name = 'calolens-${dayKey(DateTime.now())}.calolens';
        final saved = await FilePicker.saveFile(fileName: name, bytes: bytes);
        return saved == null
            ? null
            : _Success(
                eyebrow: (l) => l.backupIs,
                word: (l) => l.backupSavedWord,
                note: (l) => l.backupSavedNote(_short(name)),
              );
      },
      failed: l.backupSaveFailed,
      left: (l.backupSaved, l.backupNotSaved),
    );
  }

  Future<void> _pick() async {
    await _run(() async {
      final file = await FilePicker.pickFile();
      if (file == null) return null;
      _file = null;
      final bytes = await file.readAsBytes();
      await clearTemporaryFiles();
      if (!looksLikeBackup(bytes)) {
        throw const BackupException(BackupProblem.notABackup);
      }
      _file = (file.name, bytes);
      return null;
    }, failed: context.l.backupReadFailed);
    if (mounted && _file != null) _passFocus.requestFocus();
  }

  void _restore() {
    final l = context.l;
    if (_pass.text.isEmpty) {
      setState(() => _passProblem = l.passphraseNeeded);
      _passFocus.requestFocus();
      return;
    }
    // Settings are read again even when this page is left in the meantime.
    final settings = ref.read(settingsProvider.notifier);
    _run(
      () async {
        final r = await BackupService(ref.read(databaseProvider))
            .restore(_file!.$2, _pass.text);
        await settings.reload();
        return _Success(
          eyebrow: (l) => l.mealsRestored(r.meals),
          count: r.meals,
          note: (l) => r.meals + r.foods == 0
              ? l.backupNothingNew
              : l.backupUpToDate(r.ownFoods),
        );
      },
      failed: l.backupRestoreFailed,
      left: (l.backupRestored, l.backupNotRestored),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    if (_done case final done?) {
      return AppPage(
        title: l.backupTitle,
        action: FilledButton(
          onPressed: () => Navigator.maybePop(context),
          child: Text(l.done),
        ),
        children: [done],
      );
    }
    final choosing = _restoring && _file == null;
    return AppPage(
      title: l.backupTitle,
      action: FilledButton(
        onPressed: _busy
            ? null
            : !_restoring
            ? _create
            : choosing
            ? _pick
            : _restore,
        child: BusyLabel(
          !_restoring
              ? _busy
                    ? l.backupLocking
                    : l.createBackup
              : choosing
              ? l.chooseBackup
              : _busy
              ? l.backupOpening
              : l.restoreBackup,
          busy: _busy,
        ),
      ),
      children: [
        AbsorbPointer(
          absorbing: _busy,
          child: Semantics(
            container: true,
            // Screen readers stop at each part, not at all of them at once.
            explicitChildNodes: true,
            child: Column(
              key: _top,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Segments<bool>(
                  options: [(false, l.backupSave), (true, l.backupRestore)],
                  value: _restoring,
                  onChanged: (v) => setState(() {
                    _restoring = v;
                    _clearProblems();
                  }),
                ),
                const SizedBox(height: Gap.x26),
                if (_problem != null)
                  Semantics(liveRegion: true, child: AskBox.problem(_problem!))
                else ...[
                  Text(
                    _restoring ? l.restoreIntro : l.backupIntro,
                    style: context.text.titleMedium,
                  ),
                  const SizedBox(height: Gap.x18),
                  _restoring
                      ? _TwoLists(
                          (
                            l.restoreAdds,
                            [
                              l.restoreAddsList,
                              if (_fresh) l.settings,
                            ].join('\n'),
                          ),
                          (
                            l.restoreKeeps,
                            [
                              if (!_fresh) l.restoreKeepsSettings,
                              l.restoreKeepsList,
                            ].join('\n'),
                          ),
                          bothGood: true,
                        )
                      : _TwoLists(
                          (l.backupHolds, l.backupHoldsList),
                          (l.backupLeavesOut, l.backupLeavesOutList),
                        ),
                ],
                const SizedBox(height: Gap.x26),
                if (_restoring) ..._restoreForm() else ..._saveForm(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _saveForm() {
    final l = context.l;
    return [
      _passField(onDone: _show ? _create : _againFocus.requestFocus),
      const SizedBox(height: Gap.x11),
      if (_passProblem == null) _LengthHint(_pass.text.length),
      Grow(
        // A passphrase that can be read needs no second try.
        child: _show
            ? const SizedBox(width: double.infinity)
            : Padding(
                padding: const EdgeInsets.only(top: Gap.x13),
                child: _field(
                  _again,
                  _againFocus,
                  l.passphraseAgain,
                  problem: _againProblem,
                  onDone: _create,
                ),
              ),
      ),
      const SizedBox(height: Gap.x18),
      AskBox(child: SignedLine(AppIcons.key, l.passphraseWarning)),
    ];
  }

  List<Widget> _restoreForm() {
    if (_file == null) return const [];
    return [
      RowTile(
        icon: AppIcons.check,
        title: _short(_file!.$1),
        note: context.l.chooseOtherBackup,
        onTap: _pick,
      ),
      const SizedBox(height: Gap.x9),
      _passField(onDone: _restore),
    ];
  }

  Widget _passField({required VoidCallback onDone}) => _field(
    _pass,
    _passFocus,
    context.l.passphrase,
    problem: _passProblem,
    onDone: onDone,
    end: Padding(
      padding: const EdgeInsetsDirectional.only(end: Gap.x9),
      child: IconButton(
        tooltip: _show ? context.l.hidePassphrase : context.l.showPassphrase,
        onPressed: () => setState(() => _show = !_show),
        icon: Icon(_show ? AppIcons.eyeOff : AppIcons.eye),
      ),
    ),
  );

  Widget _field(
    TextEditingController c,
    FocusNode focus,
    String label, {
    required VoidCallback onDone,
    String? problem,
    Widget? end,
  }) => TextField(
    controller: c,
    focusNode: focus,
    obscureText: !_show,
    autocorrect: false,
    enableSuggestions: false,
    textInputAction: TextInputAction.done,
    // Room for the line about a problem below the field.
    scrollPadding: const EdgeInsets.only(top: Gap.x31, bottom: Gap.x149),
    // Keeps the keyboard open when the next field takes over.
    onEditingComplete: onDone,
    onChanged: (_) => setState(_clearProblems),
    decoration: InputDecoration(
      // Long in some languages, and there is only one line.
      label: FittedBox(fit: BoxFit.scaleDown, child: Text(label)),
      suffixIcon: end,
      error: problem == null
          ? null
          : Semantics(
              liveRegion: true,
              child: SignedLine(AppIcons.warning, problem, small: true),
            ),
    ),
  );
}

/// The name of a backup without its ending. It wraps before the date and not
/// in the middle of a word.
String _short(String name) =>
    name.replaceFirst('.calolens', '').replaceFirst('-', '-\u200b');

/// How far the passphrase is from the shortest one that is allowed.
class _LengthHint extends StatelessWidget {
  const _LengthHint(this.length);

  final int length;

  @override
  Widget build(BuildContext context) {
    final l = context.l, left = minPassphrase - length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x7,
      children: [
        ExcludeSemantics(child: Bar(value: length / minPassphrase, height: 9)),
        Text(
          length == 0
              ? l.passphraseHint(minPassphrase)
              : left > 0
              ? l.passphraseLeft(left)
              : l.passphraseGood,
          style: context.text.bodySmall,
        ),
      ],
    );
  }
}

/// Two short lists side by side: what is touched, and what is not.
class _TwoLists extends StatelessWidget {
  const _TwoLists(this.first, this.second, {this.bothGood = false});

  /// A title, and its items with a line break between them.
  final (String, String) first, second;
  final bool bothGood;

  @override
  Widget build(BuildContext context) {
    Widget list((String, String) data, IconData icon) => Semantics(
      container: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Gap.x9,
        children: [
          Text(data.$1, style: context.text.titleMedium),
          for (final item in data.$2.split('\n')) SignedLine(icon, item),
        ],
      ),
    );
    const padding = EdgeInsets.all(Gap.x18);
    final cards = [
      Sticker(
        color: Hue.info,
        padding: padding,
        child: list(first, bothGood ? AppIcons.add : AppIcons.check),
      ),
      PaperCard(
        padding: padding,
        child: list(second, bothGood ? AppIcons.check : AppIcons.close),
      ),
    ];
    return context.largeText
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Gap.x9,
            children: cards,
          )
        : IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Gap.x9,
              children: [for (final c in cards) Expanded(child: c)],
            ),
          );
  }
}

/// The work is done: one big word or number, and what it means. The words are
/// chosen when shown, because a backup can bring another app language.
class _Success extends StatelessWidget {
  const _Success({
    required this.eyebrow,
    required this.note,
    this.word,
    this.count,
  });

  final String Function(AppLocalizations) eyebrow;
  final String Function(AppLocalizations) note;
  final String Function(AppLocalizations)? word;
  final int? count;

  @override
  Widget build(BuildContext context) => Appear(
    child: Semantics(
      liveRegion: true,
      child: MergeSemantics(
        child: Padding(
          padding: const EdgeInsets.only(top: Gap.x80),
          child: Column(
            children: [
              Eyebrow(eyebrow(context.l)),
              const SizedBox(height: Gap.x18),
              if (count != null)
                Display.number(count!.toDouble(), format: fmt)
              else if (word != null)
                Display(word!(context.l)),
              const SizedBox(height: Gap.x26),
              Text(
                note(context.l),
                textAlign: TextAlign.center,
                style: context.text.titleMedium,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
