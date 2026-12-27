import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/food_sources.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/settings.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../pictures/food_sign.dart';
import '../pictures/pictures.dart';
import 'all_foods.dart';

/// Where the food data comes from, and the way to every food.
class DatabaseScreen extends ConsumerWidget {
  const DatabaseScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final sources = ref.watch(settingsProvider.select((s) => s.foodSources));
    final counts = ref.watch(foodCountsProvider).value;
    final shown = ref.watch(settingsProvider.select((s) => s.nutrients));
    void change(AppSettings Function(AppSettings) f) =>
        ref.read(settingsProvider.notifier).change(f);
    void order(FoodSources s) {
      Feel.select();
      change((a) => a.copyWith(foodSources: s));
    }

    return AppPage(
      title: l.foodDatabase,
      children: [
        _AllFoods(
          counts == null
              ? null
              : [
                  for (final e in counts.entries)
                    if (e.key == FoodSource.user || sources.has(e.key)) e.value,
                ].fold<int>(0, (a, b) => a + b),
        ),
        SectionTitle(l.foodSources),
        _SourceRow(
          title: l.yourFoods,
          note: l.yourFoodsNote,
          count: counts?[FoodSource.user],
        ),
        for (final (i, s) in sources.order.indexed)
          _SourceRow(
            key: ValueKey(s),
            title: l.sourceTitle(s),
            count: counts?[s],
            on: sources.has(s),
            onSwitch: (v) => order(sources.turned(s, on: v)),
            onUp: i == 0 ? null : () => order(sources.moved(s, i - 1)),
            onDown: i == sources.order.length - 1
                ? null
                : () => order(sources.moved(s, i + 1)),
            movable: true,
          ),
        const SizedBox(height: Gap.x7),
        Text(l.foodSourcesNote, style: context.text.bodySmall),
        SectionTitle(l.pictures),
        const _PictureRows(),
        SectionTitle(l.nutrientsShown),
        Wrap(
          spacing: Gap.x9,
          runSpacing: Gap.x7,
          children: [
            for (final e in Extra.values)
              FilterChip(
                label: Text(l.extra(e)),
                selected: shown.contains(e),
                onSelected: (on) {
                  Feel.select();
                  change(
                    (s) => s.copyWith(
                      nutrients: on
                          ? {...s.nutrients, e}
                          : s.nutrients.difference({e}),
                    ),
                  );
                },
              ),
          ],
        ),
        const SizedBox(height: Gap.x7),
        Text(l.nutrientsShownNote, style: context.text.bodySmall),
        const SizedBox(height: Gap.x26),
        RowTile(
          icon: context.largeText ? null : AppIcons.book,
          title: l.sourcesTitle,
          onTap: () => context.push('/sources'),
        ),
      ],
    );
  }
}

/// The number of foods, and a few of their pictures.
class _AllFoods extends ConsumerWidget {
  const _AllFoods(this.count);

  final int? count;

  /// Well known ones, which all have a picture inside the app.
  static const _some = [
    'recipe:masala_dosa',
    'recipe:palak_paneer',
    'recipe:samosa',
    'recipe:gulab_jamun',
    'recipe:chicken_biryani',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, n = count;
    return Semantics(
      button: true,
      child: Sticker(
        color: Hue.blue,
        onTap: () => context.push('/database/foods'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(l.allFoods, style: context.text.titleMedium),
                ),
                const Icon(AppIcons.chevronRight, size: 18),
              ],
            ),
            const SizedBox(height: Gap.x9),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                n == null ? ' ' : fmt(n.toDouble()),
                style: context.text.displaySmall,
              ),
            ),
            const SizedBox(height: Gap.x18),
            ExcludeSemantics(
              child: Wrap(
                spacing: Gap.x9,
                runSpacing: Gap.x9,
                children: [for (final id in _some) FoodSign(id: id, name: '')],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One source: its name, how many foods it has, its place and its switch.
class _SourceRow extends StatelessWidget {
  const _SourceRow({
    required this.title,
    required this.count,
    super.key,
    this.note,
    this.on = true,
    this.onSwitch,
    this.onUp,
    this.onDown,
    this.movable = false,
  });

  final String title;
  final String? note;
  final int? count;
  final bool on;

  /// Null for own foods, which are always on.
  final void Function(bool)? onSwitch;
  final VoidCallback? onUp;
  final VoidCallback? onDown;
  final bool movable;

  @override
  Widget build(BuildContext context) {
    final l = context.l, large = context.largeText;
    final arrows = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleButton(
          icon: AppIcons.up,
          label: l.moveUp(title),
          onTap: onUp,
          bare: true,
        ),
        CircleButton(
          icon: AppIcons.down,
          label: l.moveDown(title),
          onTap: onDown,
          bare: true,
        ),
      ],
    );
    final words = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Gap.x4,
      children: [
        Text(title, style: context.text.titleMedium),
        Text(
          [?note, if (count case final n?) l.foodsCounted(n)].join('\n'),
          style: context.text.bodySmall,
        ),
        if (large && movable) arrows,
      ],
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: Gap.x7),
      child: Container(
        constraints: const BoxConstraints(minHeight: 66),
        decoration: const BoxDecoration(
          color: Hue.bone,
          borderRadius: Radii.card,
        ),
        padding: const EdgeInsetsDirectional.only(
          start: Gap.x18,
          end: Gap.x13,
          top: Gap.x11,
          bottom: Gap.x11,
        ),
        child: Row(
          children: [
            Expanded(child: words),
            if (!large && movable) arrows,
            if (onSwitch case final flip?)
              Semantics(
                label: title,
                child: Switch(value: on, onChanged: flip),
              ),
          ],
        ),
      ),
    );
  }
}

/// Everything about downloading pictures.
class _PictureRows extends ConsumerStatefulWidget {
  const _PictureRows();

  @override
  ConsumerState<_PictureRows> createState() => _PictureRowsState();
}

class _PictureRowsState extends ConsumerState<_PictureRows> {
  bool _looking = false;

  static String _mb(int bytes) =>
      fmtGrams(bytes / 1e6 < 0.1 && bytes > 0 ? 0.1 : bytes / 1e6);

  Future<void> _look() async {
    if (_looking) return;
    setState(() => _looking = true);
    final news = await ref.read(picturesProvider.notifier).update(now: true);
    if (!mounted) return;
    setState(() => _looking = false);
    final l = context.l;
    news == PictureNews.failed ? Feel.stop() : Feel.success();
    showMessage(context, switch (news) {
      PictureNews.fresh => l.picturesFresh,
      PictureNews.same => l.picturesSame,
      PictureNews.failed => l.picturesFailed,
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, s = ref.watch(settingsProvider);
    final all = ref.watch(picturesProvider), large = all.large;
    final pictures = ref.read(picturesProvider.notifier);
    IconData? sign(IconData icon) => context.largeText ? null : icon;
    void change(AppSettings Function(AppSettings) f) {
      Feel.select();
      ref.read(settingsProvider.notifier).change(f);
    }

    void keep({required bool on}) {
      change((s) => s.copyWith(allPictures: on));
      on ? pictures.getAll() : pictures.stop();
    }

    Widget toggle(
      IconData icon,
      String title,
      String note,
      bool value,
      void Function(bool) set,
    ) => MergeSemantics(
      child: RowTile(
        icon: sign(icon),
        title: title,
        note: note,
        isButton: false,
        onTap: () => set(!value),
        trailing: Switch(value: value, onChanged: set),
      ),
    );

    final total = fmt(large.total.toDouble());
    final here = large.here == large.total && large.total > 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Gap.x7,
      children: [
        toggle(
          AppIcons.bowl,
          l.foodPictures,
          l.foodPicturesNote,
          s.foodPictures,
          (v) => change((s) => s.copyWith(foodPictures: v)),
        ),
        // The index comes with the first download.
        if (s.foodPictures && all.fetched != null) ...[
          toggle(
            AppIcons.download,
            l.picturesAll,
            all.running
                ? l.picturesComing(fmt(large.here.toDouble()), total)
                : here
                ? l.picturesHere(total, _mb(large.bytesHere))
                : l.picturesAllNote(_mb(large.bytesLeft)),
            s.allPictures,
            (v) => keep(on: v),
          ),
          if (all.running)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.x18),
              child: Bar(value: large.here / large.total, color: Hue.carbon),
            ),
          if (all.failed && s.allPictures && !here) ...[
            ProblemLine(l.picturesStopped),
            OutlinedButton(onPressed: pictures.getAll, child: Text(l.tryAgain)),
          ],
          const SizedBox(height: Gap.x4),
          Wrap(
            spacing: Gap.x9,
            runSpacing: Gap.x7,
            children: [
              OutlinedButton(
                style: smallPill,
                onPressed: _looking ? null : _look,
                child: PillLabel(AppIcons.repeat, l.picturesLook),
              ),
              if (large.here > 0 && !s.allPictures)
                OutlinedButton(
                  style: smallPill,
                  onPressed: () async {
                    await pictures.deleteLarge();
                    Feel.gone();
                    if (context.mounted) {
                      showMessage(context, l.picturesDeleted);
                    }
                  },
                  child: PillLabel(
                    AppIcons.delete,
                    '${l.picturesDelete} (${_mb(large.bytesHere)} MB)',
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
