import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import 'food_sign.dart';
import 'pictures.dart';

/// Who made the pictures of foods. The licences ask for it.
class PictureCreditsScreen extends ConsumerWidget {
  const PictureCreditsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final all = ref.watch(picturesProvider.select((p) => p.all)).values.toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return AppPage(
      title: l.pictureCredits,
      body: LongList(
        count: all.length + 1,
        builder: (context, i) {
          if (i == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: Gap.x18),
              child: Text(
                l.pictureCreditsIntro,
                style: context.text.bodyMedium,
              ),
            );
          }
          final picture = all[i - 1];
          return Padding(
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: RowTile(
              leading: context.wide
                  ? PictureOfFood(
                      picture.small,
                      size: FoodSign.size,
                      radius: Radii.nav,
                      instead: const SizedBox(),
                    )
                  : null,
              title: picture.name,
              note: l.pictureBy(picture.author, picture.licence),
              onTap: () => openCredit(context, picture),
            ),
          );
        },
      ),
    );
  }
}
