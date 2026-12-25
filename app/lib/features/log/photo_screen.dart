import 'dart:typed_data';

import 'package:ai_core/ai_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import 'ai_failure.dart';
import 'analyser.dart';
import 'photo_prep.dart';

/// Takes or imports a photo, then names the food with AI or with Quick match.
class PhotoScreen extends ConsumerStatefulWidget {
  const PhotoScreen({required this.slot, super.key});

  final MealSlot slot;

  @override
  ConsumerState<PhotoScreen> createState() => _PhotoScreenState();
}

class _PhotoScreenState extends ConsumerState<PhotoScreen> {
  final _note = TextEditingController();
  Uint8List? _photo;
  bool _busy = false;
  Object? _error;
  String? _notice;

  @override
  void initState() {
    super.initState();
    _recoverLost();
  }

  /// Android may close the app while the camera is open.
  Future<void> _recoverLost() async {
    try {
      final lost = await ImagePicker().retrieveLostData();
      final file = lost.files?.firstOrNull;
      if (file != null) await _use(file);
    } on Object {
      // Nothing to recover on this platform.
    }
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    final l = context.l;
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 2048,
        maxHeight: 2048,
        requestFullMetadata: false,
      );
      if (file != null) await _use(file);
    } on Exception {
      if (mounted) setState(() => _notice = l.cameraFailed);
    }
  }

  Future<void> _use(XFile file) async {
    setState(() {
      _busy = true;
      _error = null;
      _notice = null;
    });
    final ready = await preparePhoto(await file.readAsBytes());
    if (!mounted) return;
    setState(() {
      _busy = false;
      _photo = ready ?? _photo;
      if (ready == null) _notice = context.l.photoUnreadable;
    });
  }

  Future<void> _analyse(ActiveAi ai) async {
    FocusScope.of(context).unfocus();
    setState(() {
      _busy = true;
      _error = null;
      _notice = null;
    });
    final note = _note.text.trim();
    try {
      final draft = await ref
          .read(analyserProvider)
          .aiPhoto(
            ai,
            ImageInput(_photo!),
            ref.read(selectedDayProvider),
            widget.slot,
            note: note.isEmpty ? null : note,
          );
      if (!mounted) return;
      if (draft.items.isEmpty) {
        setState(() {
          _busy = false;
          _notice = context.l.noFoodInPhoto;
        });
        return;
      }
      context.pushReplacement('/review', extra: draft);
    } on AiException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, ai = ref.watch(activeAiProvider).value;
    final photo = _photo;
    return Scaffold(
      appBar: AppBar(title: Text(l.photoTitle)),
      body: PageBody(
        children: [
          AspectRatio(
            aspectRatio: 4 / 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: ColoredBox(
                color: context.palette.steel,
                child: photo == null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(l.photoTips, textAlign: TextAlign.center),
                        ),
                      )
                    : Semantics(
                        label: l.mealPhoto,
                        image: true,
                        child: Image.memory(photo, fit: BoxFit.cover),
                      ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : () => _pick(ImageSource.camera),
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: Text(l.camera),
                ),
              ),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : () => _pick(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(l.gallery),
                ),
              ),
            ],
          ),
          if (photo != null && ai != null) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _note,
              enabled: !_busy,
              maxLength: 200,
              decoration: InputDecoration(
                labelText: l.noteOptional,
                hintText: l.noteHint,
                counterText: '',
              ),
            ),
          ],
          if (_notice != null) ...[
            const SizedBox(height: 16),
            AskBox(child: Text(_notice!)),
          ],
          if (_error != null && ai != null) ...[
            const SizedBox(height: 16),
            AiFailure(error: _error!, provider: ai.name),
          ],
          if (_busy) ...[
            const SizedBox(height: 24),
            const Center(child: CircularProgressIndicator()),
            if (photo != null && ai != null) ...[
              const SizedBox(height: 12),
              Text(l.analysing(ai.name), textAlign: TextAlign.center),
            ],
          ],
          const SizedBox(height: 20),
          if (ai != null) ...[
            FilledButton(
              onPressed: photo == null || _busy ? null : () => _analyse(ai),
              child: Text(l.findFoods),
            ),
            const SizedBox(height: 8),
            Text(
              l.photoGoesTo(ai.name),
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
          ] else ...[
            Text(l.photoNeedsAi, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: () => context.push('/ai'),
              child: Text(l.setUpAi),
            ),
          ],
        ],
      ),
    );
  }
}
