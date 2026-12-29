import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/diary.dart';
import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/pill_label.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/waiting.dart';
import '../log/log_actions.dart';
import 'meal_photo.dart';

/// "Today" or "Thu 24 Dec", with the year when it is not this one.
String _date(AppLocalizations l, DateTime d) => d.year == DateTime.now().year
    ? l.day(d)
    : DateFormat('d MMM y', l.localeName).format(d);

String _foods(AppLocalizations l, Meal m) =>
    l.list([for (final e in m.entries) l.entry(e)]);

/// Every meal photo, by day, the newest first.
class PhotosScreen extends ConsumerWidget {
  const PhotosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, loaded = ref.watch(photosProvider);
    final meals = loaded.value;
    if (meals != null && meals.isEmpty) return const _NoPhotos();
    return AppPage(
      title: l.photosTitle,
      body: meals != null
          ? _Days(meals)
          : PageBody(
              children: [
                Waiting(
                  loaded,
                  lines: 5,
                  problem: l.photosFailed,
                  onRetry: () => ref.invalidate(photosProvider),
                ),
              ],
            ),
    );
  }
}

class _Days extends ConsumerWidget {
  const _Days(this.meals);

  final List<Meal> meals;

  Future<void> _deleteAll(BuildContext context, WidgetRef ref) async {
    final l = context.l;
    if (!await confirm(
      context,
      title: l.photosDeleteAllTitle,
      body: l.photosDeleteAllBody,
      action: l.photosDeleteAll,
    )) {
      return;
    }
    var text = l.photosDeleted, feel = Feel.gone;
    try {
      await ref
          .read(diaryProvider)
          .deletePhotos(photosIn(ref.read(appDirProvider)));
    } on Object {
      text = l.photosNotDeleted;
      feel = Feel.stop;
    }
    feel();
    if (context.mounted) showMessage(context, text);
  }

  /// Two or three photos in a line, so that every line is full. A single one
  /// gets the whole width.
  static Iterable<List<Meal>> _lines(List<Meal> day, int most) sync* {
    for (var i = 0; i < day.length;) {
      final left = day.length - i;
      final n = math.min(left, most == 3 && left == 4 ? 2 : most);
      yield day.sublist(i, i += n);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final days = <String, List<Meal>>{};
    for (final m in meals) {
      (days[m.row.day] ??= []).add(m);
    }
    final page = math.min(600, MediaQuery.sizeOf(context).width) - 2 * Gap.page;
    final parts = <Widget>[
      for (final (i, day) in days.values.indexed) ...[
        SectionTitle(
          _date(l, day.first.row.loggedAt),
          top: i == 0 ? Gap.x7 : Gap.x26,
        ),
        for (final line in _lines(day, context.largeText ? 2 : 3))
          Padding(
            padding: const EdgeInsets.only(bottom: Gap.x7),
            child: SizedBox(
              height: line.length == 1
                  ? page / 2
                  : (page - (line.length - 1) * Gap.x7) / line.length,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Gap.x7,
                children: [
                  for (final m in line)
                    Expanded(
                      child: _Tile(
                        m,
                        width: page / line.length,
                        wide: line.length == 1,
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
      const SizedBox(height: Gap.x35),
      Text(l.photosWhere, style: context.text.bodySmall),
      const SizedBox(height: Gap.x18),
      OutlinedButton(
        onPressed: () => _deleteAll(context, ref),
        child: PillLabel(AppIcons.delete, l.photosDeleteAll),
      ),
    ];
    // Built as they come into view, because there can be hundreds.
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: ListView.builder(
          padding: EdgeInsets.fromLTRB(
            Gap.page,
            0,
            Gap.page,
            Gap.x31 + MediaQuery.paddingOf(context).bottom,
          ),
          itemCount: parts.length,
          itemBuilder: (_, i) => parts[i],
        ),
      ),
    );
  }
}

/// One photo with its calories. A tap opens it.
class _Tile extends ConsumerWidget {
  const _Tile(this.meal, {required this.width, required this.wide});

  final Meal meal;
  final double width;

  /// Alone in its line, with room for the name of the meal.
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, row = meal.row;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    final kcal = l.kcal(fmt(meal.total.kcal));
    return Semantics(
      container: true,
      button: true,
      label: l.list([l.slot(meal.slot), _foods(l, meal), if (!hide) kcal]),
      excludeSemantics: true,
      onTap: () => context.push('/photos/${row.id}'),
      child: Pressable(
        borderRadius: Radii.card,
        onTap: () => context.push('/photos/${row.id}'),
        child: Stack(
          fit: StackFit.expand,
          children: [
            MealPhoto(row.photoPath!, width: width),
            if (!hide)
              Align(
                alignment: AlignmentDirectional.bottomStart,
                child: Padding(
                  padding: const EdgeInsets.all(Gap.x7),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Tag(
                      wide ? '${l.slot(meal.slot)}, $kcal' : kcal,
                      outlined: true,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Says how the page fills, and offers the step that is missing.
class _NoPhotos extends ConsumerWidget {
  const _NoPhotos();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final keeps = ref.watch(settingsProvider.select((s) => s.keepPhotos));
    return AppPage(
      title: l.photosTitle,
      action: FilledButton(
        onPressed: keeps
            ? () => logWay(
                context,
                ref,
                MealSlot.at(ref.read(clockProvider)()),
                LogWay.photo,
              )
            : () => ref
                  .read(settingsProvider.notifier)
                  .change((s) => s.copyWith(keepPhotos: true)),
        child: keeps
            ? PillLabel(AppIcons.camera, l.newPhoto)
            : Text(l.keepPhotos),
      ),
      children: [
        const SizedBox(height: Gap.x42),
        const ExcludeSemantics(child: Center(child: _Stack())),
        const SizedBox(height: Gap.x26),
        Semantics(
          header: true,
          child: Text(
            keeps ? l.photosEmpty : l.photosOff,
            textAlign: TextAlign.center,
            style: context.text.headlineLarge,
          ),
        ),
        const SizedBox(height: Gap.x11),
        Text(
          keeps ? l.photosEmptyBody : l.photosOffBody,
          textAlign: TextAlign.center,
          style: context.text.bodyLarge?.copyWith(color: Hue.ash),
        ),
      ],
    );
  }
}

/// Three empty photo cards, turned like stickers.
class _Stack extends StatelessWidget {
  const _Stack();

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 2 * Gap.x105 + Gap.x35,
    height: Gap.x149,
    child: Stack(
      alignment: Alignment.center,
      children: [
        for (final (x, turn, color, icon) in const [
          (-1.0, -0.14, Hue.pink, AppIcons.curry),
          (1.0, 0.12, Hue.blue, AppIcons.fruit),
          (0.0, -0.03, Hue.yellow, AppIcons.photo),
        ])
          Align(
            alignment: Alignment(x, 0),
            child: Transform.rotate(
              angle: turn,
              child: Container(
                width: Gap.x105,
                height: Gap.x105,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: Radii.card,
                  border: const Border.fromBorderSide(hairline),
                ),
                // Out from under the card in the middle.
                alignment: Alignment(x * 0.5, 0),
                child: Icon(icon, size: Gap.x42),
              ),
            ),
          ),
      ],
    ),
  );
}

/// One photo in full, with what was in the meal. A swipe shows the next one.
class PhotoScreenOf extends ConsumerStatefulWidget {
  const PhotoScreenOf(this.mealId, {super.key});

  final String mealId;

  @override
  ConsumerState<PhotoScreenOf> createState() => _PhotoScreenOfState();
}

class _PhotoScreenOfState extends ConsumerState<PhotoScreenOf> {
  PageController? _pages;
  int _at = 0;
  bool _deleted = false;

  @override
  void dispose() {
    _pages?.dispose();
    super.dispose();
  }

  /// The meal stays. The file goes once the way back is gone.
  Future<void> _delete(Meal meal) async {
    if (_deleted) return;
    setState(() => _deleted = true);
    final diary = ref.read(diaryProvider), l = context.l;
    final path = meal.row.photoPath!;
    final file = photoFile(ref.read(appDirProvider), path);
    try {
      await diary.setPhoto(meal.row.id, null);
    } on Object {
      if (!mounted) return;
      setState(() => _deleted = false);
      Feel.stop();
      return showMessage(context, l.photoNotDeleted);
    }
    Feel.gone();
    if (!mounted) return;
    showMessage(
      context,
      l.photoDeleted,
      action: MessageAction(
        label: l.undo,
        onPressed: () => diary.setPhoto(meal.row.id, path),
      ),
      // When the app closes before that, a later start deletes it.
      onGone: () => file.delete().ignore(),
    );
    if (!leftPage(this)) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, loaded = ref.watch(photosProvider);
    // The page keeps its photos while it closes after one was deleted.
    final all = _shown = _deleted ? _shown : loaded.value ?? _shown;
    if (all.isEmpty) {
      // Its last meal was deleted on the page after this one.
      if (loaded.hasValue) return const _NoPhotos();
      return AppPage(
        title: l.photosTitle,
        children: [
          Waiting(
            loaded,
            lines: 5,
            problem: l.photosFailed,
            onRetry: () => ref.invalidate(photosProvider),
          ),
        ],
      );
    }
    if (_pages == null) {
      _at = math.max(0, all.indexWhere((m) => m.row.id == widget.mealId));
      _pages = PageController(initialPage: _at);
    }
    final at = math.min(_at, all.length - 1), meal = all[at];
    return AppPage(
      title: l.slot(meal.slot),
      note: all.length > 1 ? l.photoOf(at + 1, all.length) : null,
      actions: [
        CircleButton(
          icon: AppIcons.delete,
          label: l.photoDelete,
          onTap: () => _delete(meal),
        ),
      ],
      action: OutlinedButton(
        onPressed: () => context.push('/meal/${meal.row.id}'),
        child: PillLabel(AppIcons.edit, l.editMeal),
      ),
      body: PageView.builder(
        controller: _pages,
        itemCount: all.length,
        onPageChanged: (i) {
          Feel.select();
          setState(() => _at = i);
        },
        itemBuilder: (_, i) => _Photo(all[i]),
      ),
    );
  }

  List<Meal> _shown = const [];
}

class _Photo extends ConsumerWidget {
  const _Photo(this.meal);

  final Meal meal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l, at = meal.row.loggedAt;
    final hide = ref.watch(settingsProvider.select((s) => s.hideNumbers));
    final size = MediaQuery.sizeOf(context);
    return PageBody(
      children: [
        Semantics(
          image: true,
          label: l.mealPhoto,
          // The whole photo, in a space of one height so that nothing jumps.
          child: SizedBox(
            height: math.min(size.width - 2 * Gap.page, size.height * 0.4),
            child: Center(child: MealPhoto(meal.row.photoPath!, whole: true)),
          ),
        ),
        const SizedBox(height: Gap.x26),
        MergeSemantics(
          child: Column(
            children: [
              Eyebrow('${_date(l, at)}, ${l.time(at)}'),
              if (!hide) ...[
                const SizedBox(height: Gap.x4),
                Text(
                  l.kcal(fmt(meal.total.kcal)),
                  style: context.text.headlineLarge,
                ),
              ],
              const SizedBox(height: Gap.x9),
              Text(
                _foods(l, meal),
                textAlign: TextAlign.center,
                style: context.text.bodyLarge,
              ),
            ],
          ),
        ),
        if (!hide) ...[const SizedBox(height: Gap.x26), MacroRow(meal.total)],
      ],
    );
  }
}
