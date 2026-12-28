import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/signs.dart';
import '../../core/temp_files.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/surfaces.dart';
import '../log/photo_prep.dart';
import '../pictures/food_image.dart';
import '../pictures/food_sign.dart';
import '../pictures/picture_pack.dart';
import '../pictures/pictures.dart';

/// The picture somebody chose for a food: their own [photo], the picture of
/// the app with this [key], the [usual] one, or none of them for no picture.
@immutable
class PictureChoice {
  const PictureChoice({this.photo, this.key, this.usual = false});

  final Uint8List? photo;
  final String? key;
  final bool usual;
}

enum _Way { camera, gallery, app, none, usual }

/// The picture in the food editor, with the button that changes it.
class PictureField extends ConsumerWidget {
  const PictureField({
    required this.food,
    required this.kind,
    required this.choice,
    required this.onChoice,
    super.key,
  });

  /// Null for a new food.
  final Food? food;
  final FoodKind kind;

  /// Null while nothing was chosen in this form.
  final PictureChoice? choice;
  final void Function(PictureChoice) onChoice;

  /// Foods of the database have a picture of their own to go back to.
  bool get _hasUsual => food != null && !food!.id.startsWith('user:');

  Future<void> _choose(BuildContext context, {required bool has}) async {
    FocusScope.of(context).unfocus();
    final l = context.l, large = context.largeText;
    final way = await showAppSheet<_Way>(
      context,
      title: l.picture,
      builder: (sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Gap.x7,
        children: [
          for (final (way, icon, title) in [
            (_Way.camera, AppIcons.camera, l.pictureTake),
            (_Way.gallery, AppIcons.gallery, l.gallery),
            (_Way.app, AppIcons.bowl, l.pictureChoose),
            if (_hasUsual) (_Way.usual, AppIcons.undo, l.pictureUsual),
            if (has) (_Way.none, AppIcons.close, l.pictureNone),
          ])
            RowTile(
              icon: large ? null : icon,
              title: title,
              onTap: () => Navigator.pop(sheet, way),
            ),
        ],
      ),
    );
    if (way == null || !context.mounted) return;
    switch (way) {
      case _Way.camera || _Way.gallery:
        await _photo(context, gallery: way == _Way.gallery);
      case _Way.app:
        final key = await context.push<String>('/pictures');
        if (key != null) onChoice(PictureChoice(key: key));
      case _Way.none:
        onChoice(const PictureChoice());
      case _Way.usual:
        onChoice(const PictureChoice(usual: true));
    }
  }

  Future<void> _photo(BuildContext context, {required bool gallery}) async {
    final l = context.l;
    void tell(String text) {
      Feel.stop();
      if (context.mounted) showMessage(context, text);
    }

    try {
      final file = await ImagePicker().pickImage(
        source: gallery ? ImageSource.gallery : ImageSource.camera,
        maxWidth: 2048,
        maxHeight: 2048,
        requestFullMetadata: false,
      );
      if (file == null) return;
      final photo = await prepareFoodPhoto(await takePhoto(file));
      photo == null
          ? tell(l.photoUnreadable)
          : onChoice(PictureChoice(photo: photo));
    } on Object catch (e) {
      tell(
        gallery
            ? l.galleryClosed
            : e is PlatformException && e.code == 'camera_access_denied'
            ? l.cameraDenied
            : l.cameraClosed,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, chosen = choice, id = food?.id;
    final FoodImage image;
    if (chosen == null) {
      image = id == null
          ? (own: null, picture: null, similar: false, kind: kind)
          : ref.watch(foodImageProvider(id));
    } else {
      final key = chosen.usual ? food?.picture : chosen.key;
      image = (
        own: chosen.photo,
        picture: ref.watch(picturesProvider.select((p) => p[key])),
        similar: false,
        kind: kind,
      );
    }
    final bytes = image.own ?? image.picture?.small;
    final sign = Center(child: Icon(kindSign(kind), size: Gap.x31));
    return Row(
      spacing: Gap.x13,
      children: [
        if (bytes == null)
          ExcludeSemantics(
            child: Container(
              width: Gap.x80,
              height: Gap.x80,
              decoration: const BoxDecoration(
                color: Hue.bone,
                borderRadius: Radii.card,
              ),
              child: sign,
            ),
          )
        else
          PictureOfFood(
            bytes,
            size: Gap.x80,
            radius: Radii.card,
            instead: sign,
          ),
        Flexible(
          child: OutlinedButton(
            style: smallPill,
            onPressed: () => _choose(context, has: bytes != null),
            child: PillLabel(AppIcons.photo, l.picture),
          ),
        ),
      ],
    );
  }
}

/// All pictures of the app, to choose one. Pops with its key.
class PicturePickerScreen extends ConsumerStatefulWidget {
  const PicturePickerScreen({super.key});

  @override
  ConsumerState<PicturePickerScreen> createState() =>
      _PicturePickerScreenState();
}

class _PicturePickerScreenState extends ConsumerState<PicturePickerScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = context.l, words = normalise(_query).split(' ');
    // Foods of one kind share a file, which stands here once.
    final seen = <String>{};
    final all = [
      for (final p in ref.watch(picturesProvider.select((p) => p.all)).values)
        if (seen.add(p.file)) p,
    ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    final found = [
      for (final p in all)
        if (words.every((w) => ' ${normalise(p.name)}'.contains(' $w'))) p,
    ];
    return AppPage(
      title: l.pictureChoose,
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Gap.page),
                child: TextField(
                  textInputAction: TextInputAction.search,
                  onChanged: (t) => setState(() => _query = t.trim()),
                  style: context.text.bodyLarge?.copyWith(height: 1.25),
                  decoration: InputDecoration(
                    hintText: l.searchPictures,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: Gap.x18,
                    ),
                    prefixIcon: const Icon(AppIcons.search),
                  ),
                ),
              ),
              Expanded(
                child: found.isEmpty
                    ? PageBody(
                        children: [
                          Text(
                            l.noFoodsHere,
                            style: context.text.headlineSmall,
                          ),
                        ],
                      )
                    : GridView.builder(
                        padding: EdgeInsets.fromLTRB(
                          Gap.page,
                          Gap.x18,
                          Gap.page,
                          Gap.x31 + MediaQuery.paddingOf(context).bottom,
                        ),
                        keyboardDismissBehavior:
                            ScrollViewKeyboardDismissBehavior.onDrag,
                        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: Gap.x105,
                          mainAxisExtent:
                              Gap.x80 +
                              Gap.x7 +
                              MediaQuery.textScalerOf(context).scale(38),
                          mainAxisSpacing: Gap.x13,
                          crossAxisSpacing: Gap.x9,
                        ),
                        itemCount: found.length,
                        itemBuilder: (context, i) => _Choice(found[i]),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice(this.picture);

  final FoodPicture picture;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: Pressable(
      borderRadius: Radii.card,
      onTap: () {
        Feel.select();
        context.pop(picture.key);
      },
      child: Column(
        spacing: Gap.x7,
        children: [
          PictureOfFood(
            picture.small,
            size: Gap.x80,
            radius: Radii.card,
            instead: const SizedBox(),
          ),
          Expanded(
            child: Text(
              picture.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
          ),
        ],
      ),
    ),
  );
}
