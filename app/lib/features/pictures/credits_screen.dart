import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import 'food_sign.dart';
import 'picture_pack.dart';
import 'pictures.dart';

/// Every picture this phone has, with its food.
final _creditsProvider = FutureProvider.autoDispose<List<(Food, FoodPicture)>>((
  ref,
) async {
  final all = ref.watch(picturesProvider);
  final foods = ref.watch(foodsProvider);
  final ids = {
    ...?all.small?.all.map((e) => e.key),
    ...?all.sharp?.all.map((e) => e.key),
    ...all.found.keys,
  };
  return [for (final f in await foods.byIds(ids)) (f, all.of(f.id)!)];
});

/// Who made the pictures of foods. The licences ask for it.
class PictureCreditsScreen extends ConsumerWidget {
  const PictureCreditsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, list = ref.watch(_creditsProvider).value;
    final sorted = [...?list]
      ..sort((a, b) => l.food(a.$1).compareTo(l.food(b.$1)));
    return AppPage(
      title: l.pictureCredits,
      children: [
        Text(l.pictureCreditsIntro, style: context.text.bodyMedium),
        const SizedBox(height: Gap.x18),
        for (final (food, picture) in sorted)
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: RowTile(
              leading: context.wide
                  ? FoodSign(id: food.id, name: food.name)
                  : null,
              title: l.food(food),
              note: l.pictureBy(picture.author, picture.licence),
              onTap: () => openCredit(context, picture),
            ),
          ),
      ],
    );
  }
}
