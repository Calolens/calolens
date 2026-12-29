import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_core/food_core.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/icons.dart';
import '../../core/motion.dart';
import '../../core/state.dart';
import '../../core/temp_files.dart';
import '../../core/text.dart';
import '../../core/theme.dart';
import '../../core/units.dart';
import '../../widgets/common.dart';
import '../../widgets/controls.dart';
import '../../widgets/fold.dart';
import '../../widgets/signed_line.dart';
import '../../widgets/surfaces.dart';
import '../../widgets/whole_words.dart';
import '../database/all_foods.dart' show isOwnFood;
import '../log/photo_prep.dart';
import '../scan/label_reader.dart';
import 'picture_choice.dart';

/// Names the last of the user's own foods that was saved, deleted or brought
/// back, so that an open list of foods loads again.
final ownFoodsChangedProvider =
    NotifierProvider<OwnFoodsChanged, ({int times, String id})>(
      OwnFoodsChanged.new,
    );

class OwnFoodsChanged extends Notifier<({int times, String id})> {
  @override
  ({int times, String id}) build() => (times: 0, id: '');

  void tell(String id) => state = (times: state.times + 1, id: id);
}

/// A form as it was left, for undo.
typedef _Left = ({
  Food? food,
  List<String> texts,
  PortionUnit unit,
  bool hasMeasure,
  bool perOne,
  bool macrosOpen,
  bool moreOpen,
  bool typed,
  FoodKind? kind,
  PictureChoice? picture,
  Map<int, _Mark> marks,
});

/// Values to start the form with, for example from an AI estimate.
class FoodSeed {
  const FoodSeed({
    this.id,
    this.name,
    this.per100g,
    this.servingGrams,
    this.source = FoodSource.user,
    this.onLate,
    this.brand,
    this.weight,
    this.label,
    this.tablePhoto,
  }) : _left = null;

  FoodSeed._again(FoodSeed? first, _Left this._left, {this.onLate})
    : id = first?.id,
      name = first?.name,
      per100g = first?.per100g,
      servingGrams = first?.servingGrams,
      source = first?.source ?? FoodSource.user,
      brand = first?.brand,
      weight = first?.weight,
      label = first?.label,
      tablePhoto = first?.tablePhoto;

  /// Where to keep the food, for one that has to be found again by its
  /// barcode.
  final String? id;
  final String? name;
  final Nutrients? per100g;

  /// Starts the form with the numbers of one serving of this weight.
  final double? servingGrams;
  final FoodSource source;
  final String? brand;

  /// The usual weight, while the form starts with the numbers for 100 g.
  final double? weight;

  /// What was read from the packet, to compare with [tablePhoto].
  final LabelReading? label;
  final Uint8List? tablePhoto;

  /// Takes the food when the form was left, brought back with undo and then
  /// saved. The page that opened it has stopped waiting by then.
  final void Function(Food)? onLate;

  final _Left? _left;
}

/// Adds a food of the user, or changes any food. Pops with the saved [Food].
///
/// Only a name and the kcal are needed. Everything else is folded away.
class CustomFoodScreen extends ConsumerStatefulWidget {
  const CustomFoodScreen({super.key, this.food, this.seed});

  final Food? food;
  final FoodSeed? seed;

  @override
  ConsumerState<CustomFoodScreen> createState() => _CustomFoodScreenState();
}

/// Why a number of a label stands out.
enum _Mark { check, missing }

/// Something wrong with the numbers.
enum _Clash { kcalTooHigh, macrosTooHeavy, macrosDiffer }

class _CustomFoodScreenState extends ConsumerState<CustomFoodScreen> {
  late final _food = widget.food ?? widget.seed?._left?.food;

  /// What the form was filled with, also later by a scan.
  late FoodSeed? _seed = widget.seed;
  LabelReading? get _label => _seed?.label;
  Nutrients? get _start => _food?.per100g ?? _seed?.per100g;

  /// The numbers of the label that need a look, or were not found.
  final _marks = <TextEditingController, _Mark>{};
  late final _serving = _food?.servings.firstOrNull;
  late final _name = TextEditingController(
    text: _food?.name ?? _capital(widget.seed?.name),
  );
  late final _brand = TextEditingController(
    text: _food?.brand ?? widget.seed?.brand,
  );
  late final _grams = TextEditingController(
    text: _plain(_serving?.grams ?? _weightOf(widget.seed)),
  );
  final _kcal = TextEditingController();
  final _protein = TextEditingController();
  final _carbs = TextEditingController();
  final _fat = TextEditingController();
  final _fiber = TextEditingController();
  final _sugar = TextEditingController();
  final _satFat = TextEditingController();
  final _sodium = TextEditingController();
  final _nameFocus = FocusNode(),
      _kcalFocus = FocusNode(),
      _gramsFocus = FocusNode(),
      _proteinFocus = FocusNode(),
      _carbsFocus = FocusNode(),
      _fatFocus = FocusNode(),
      _fiberFocus = FocusNode(),
      _sugarFocus = FocusNode(),
      _satFatFocus = FocusNode(),
      _sodiumFocus = FocusNode();
  late final _texts = [
    _name, _brand, _grams, _kcal, _protein, _carbs, _fat, _fiber, //
    _sugar, _satFat, _sodium,
  ];
  final _clashKey = GlobalKey(), _energyKey = GlobalKey();

  late PortionUnit _unit = _serving?.unit ?? PortionUnit.serving;

  /// Whether the user said which measure is usual.
  late bool _hasMeasure = _serving != null;

  /// A food of the database, whose numbers are there for 100 g.
  late final _listed = _food != null && !isOwnFood(_food);

  /// Whether the numbers are for one [_unit] and not for 100 g.
  late bool _perOne =
      !_listed &&
      (_food != null
          ? _parse(_grams) != null
          : _seed?.servingGrams != null || (_label?.perServing ?? false));
  late bool _macrosOpen = _estimate || _listed || _label != null;
  bool _moreOpen = false;
  bool _kindOpen = false;

  /// What was chosen here. Null leaves the kind and the picture as they are.
  FoodKind? _kind;
  PictureChoice? _picture;

  /// The name as the form shows it, which for a dish is the one in the language
  /// of the app, and the weight as it was filled in.
  String? _shownName;
  late final _shownGrams = _plain(_serving?.grams);

  FoodKind get _kindNow =>
      _kind ?? _food?.ownKind ?? FoodKind.of(_name.text.trim());

  /// While false, the numbers are the ones the form started with.
  bool _typed = false;
  bool _changed = false;

  /// Missing values are only named after a try to save.
  bool _tried = false;
  bool _saving = false;

  /// The values for 100 g from which the numbers for one [_unit] were worked
  /// out here. Until one of them is typed, they follow the weight.
  Map<TextEditingController, double>? _base;

  /// Whether the numbers came for 100 g, from a label or a food.
  bool get _from100 => _label != null ? !_label!.perServing : _start != null;

  /// Writes the numbers again for the weight that one [_unit] has now.
  void _follow() {
    final base = _base;
    if (!_perOne || base == null) return;
    if (!_typed) return _fill();
    for (final MapEntry(key: c, value: v) in base.entries) {
      c.text = _plain(v * _weight / 100, 2)!;
    }
  }

  bool get _estimate => _seed?.source == FoodSource.aiEstimate;

  /// Names from speech or a photo come in small letters.
  static String? _capital(String? s) =>
      s == null || s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

  static String? _plain(double? v, [int digits = 1]) =>
      v?.toStringAsFixed(digits).replaceFirst(RegExp(r'\.?0+$'), '');

  static double? _weightOf(FoodSeed? s) =>
      s?.servingGrams ?? s?.weight ?? s?.label?.servingGrams;

  /// A comma can be a decimal point, as in 71,4. In kcal and in a weight it
  /// can also stand for thousands, as in 1,200.
  double? _parse(TextEditingController c) =>
      readNumber(c.text, thousands: c == _kcal || c == _grams);

  /// Whether something was typed that is not a number, or a weight of 0.
  bool _isWrong(TextEditingController c) {
    if (c.text.trim().isEmpty) return false;
    final v = _parse(c);
    return v == null || c == _grams && v <= 0;
  }

  @override
  void initState() {
    super.initState();
    final left = widget.seed?._left;
    if (left == null) {
      _fill();
      return _mark();
    }
    for (final (i, c) in _texts.indexed) {
      c.text = left.texts[i];
    }
    _unit = left.unit;
    _hasMeasure = left.hasMeasure;
    _perOne = left.perOne;
    _macrosOpen = left.macrosOpen;
    _moreOpen = left.moreOpen;
    _typed = left.typed;
    if (_perOne && !_typed && _from100) _base = {};
    _kind = left.kind;
    _picture = left.picture;
    _marks.addAll({
      for (final MapEntry(:key, :value) in left.marks.entries)
        _texts[key]: value,
    });
    _changed = true;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final food = _food;
    if (food == null || _shownName != null) return;
    // The name alone, without the brand.
    final shown = food.brand == null ? context.l.food(food) : food.name;
    if (_name.text == food.name) _name.text = shown;
    _shownName = shown;
  }

  @override
  void dispose() {
    for (final c in _texts) {
      c.dispose();
    }
    for (final f in [
      _nameFocus, _kcalFocus, _gramsFocus, _proteinFocus, _carbsFocus, //
      _fatFocus, _fiberFocus, _sugarFocus, _satFatFocus, _sodiumFocus,
    ]) {
      f.dispose();
    }
    super.dispose();
  }

  /// Shows the numbers the form started with for the chosen amount.
  void _fill() {
    if (_label case final label?) {
      final part = _perOne && !label.perServing ? _weight / 100 : 1;
      for (final (c, f) in _printed) {
        final v = label[f];
        // Compared with the packet, so with all its digits.
        c.text = v == null ? '' : _plain(v * part, 2)!;
      }
      return;
    }
    final n = _start?.scale(_perOne ? _weight / 100 : 1);
    if (n == null) return;
    // A nutrient that was left empty is saved as 0. It stays empty here.
    double? given(double v) => _food != null && v == 0 ? null : v;
    for (final (c, v) in [
      (_kcal, n.kcal),
      (_protein, given(n.protein)),
      (_carbs, given(n.carbs)),
      (_fat, given(n.fat)),
      (_fiber, n.fiber),
      (_sugar, n.sugar),
      (_satFat, n.satFat),
      (_sodium, n.sodiumMg?.roundToDouble()),
    ]) {
      c.text = _plain(v) ?? '';
    }
  }

  late final _printed = [
    (_kcal, LabelField.kcal),
    (_protein, LabelField.protein),
    (_carbs, LabelField.carbs),
    (_fat, LabelField.fat),
    (_fiber, LabelField.fiber),
    (_sugar, LabelField.sugar),
    (_satFat, LabelField.satFat),
    (_sodium, LabelField.sodium),
  ];

  void _mark() {
    _marks.clear();
    final label = _label;
    if (label == null) return;
    for (final (c, f) in _printed) {
      final v = label.values[f];
      if (v == null) {
        if (LabelReading.main.contains(f)) _marks[c] = _Mark.missing;
      } else if (v.doubtful) {
        _marks[c] = _Mark.check;
      }
    }
    if (label.perServing && label.servingGrams == null) {
      _marks[_grams] = _Mark.missing;
    }
  }

  /// Fills the form from a packet. What was typed before stays, apart from
  /// the numbers.
  Future<void> _scan() async {
    FocusScope.of(context).unfocus();
    final seed = await context.push<FoodSeed>('/scan?fill=1');
    if (seed == null || !mounted) return;
    setState(() {
      _seed = seed;
      if (_name.text.trim().isEmpty) _name.text = _capital(seed.name) ?? '';
      if (_brand.text.trim().isEmpty) _brand.text = seed.brand ?? '';
      if (seed.label != null || seed.per100g != null) {
        _grams.text = _plain(_weightOf(seed)) ?? '';
        _perOne = seed.label?.perServing ?? false;
        _base = null;
        _macrosOpen = true;
        _typed = false;
        _fill();
      }
      _mark();
      _changed = true;
    });
  }

  bool _naming = false;

  /// The front of the packet: its picture, and its name when there is none.
  Future<void> _front() async {
    FocusScope.of(context).unfocus();
    final l = context.l, reader = ref.read(labelReaderProvider);
    void tell(String text) {
      Feel.stop();
      if (mounted) showMessage(context, text);
    }

    final Uint8List bytes;
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.camera,
        maxWidth: 2048,
        maxHeight: 2048,
        requestFullMetadata: false,
      );
      if (file == null) return;
      bytes = await takePhoto(file);
    } on Object catch (e) {
      return tell(
        e is PlatformException && e.code == 'camera_access_denied'
            ? l.cameraDenied
            : l.cameraClosed,
      );
    }
    if (!mounted) return;
    setState(() => _naming = true);
    final photo = await prepareFoodPhoto(bytes);
    String? name;
    if (_name.text.trim().isEmpty) {
      try {
        final pixels = await pixelsOf(bytes);
        if (pixels != null) name = suggestName(await reader.readText(pixels));
      } on Object {
        // The name can be typed.
      }
    }
    if (!mounted) return;
    setState(() {
      _naming = false;
      if (photo == null) return;
      _picture = PictureChoice(photo: photo);
      _changed = true;
      if (name != null && _name.text.trim().isEmpty) _name.text = name;
    });
    if (photo == null) return tell(l.photoUnreadable);
    if (_name.text.trim().isEmpty) {
      tell(l.frontNoName);
      _nameFocus.requestFocus();
    } else {
      Feel.found();
    }
  }

  void _setPerOne(bool v) => setState(() {
    if (v == _perOne) return;
    final base = _base;
    _perOne = v;
    if (v && _from100) {
      _base = {for (final (c, _) in _printed) c: ?_parse(c)};
    } else {
      _base = null;
    }
    if (!_typed) return _fill();
    if (v) return _follow();
    for (final MapEntry(key: c, :value) in (base ?? const {}).entries) {
      c.text = _plain(value, 2)!;
    }
  });

  /// The measures push the number that is being typed down while they unfold,
  /// so the page moves up with them.
  void _pushed(double height, Animation<double> progress) {
    void after() => WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _showEnergy(Duration.zero);
    });
    void done(AnimationStatus s) {
      if (s.isAnimating) return;
      progress
        ..removeListener(after)
        ..removeStatusListener(done);
    }

    after();
    if (progress.value == 1) return;
    progress
      ..addListener(after)
      ..addStatusListener(done);
  }

  /// Typed numbers stay as they are: one katori still has the same energy.
  void _setUnit(PortionUnit u) => setState(() {
    _unit = u;
    _hasMeasure = _changed = true;
    if (!_perOne) return;
    _base == null ? _typed = true : _follow();
  });

  /// The measures can push the number that is being typed under the keyboard.
  void _showEnergy([Duration duration = Motion.move]) {
    final field = _energyKey.currentContext;
    if (!_kcalFocus.hasFocus || field == null) return;
    Scrollable.ensureVisible(
      field,
      duration: Motion.of(context, duration),
      curve: Motion.curve,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
    );
  }

  String get _one => context.l.unit(_unit, 1, Units.metric);

  /// Grams in one [_unit]. Without a number, its usual weight.
  double get _weight {
    final g = _parse(_grams);
    return g == null || g <= 0 ? genericUnitGrams[_unit]! : g;
  }

  /// The energy in protein, carbs and fat.
  double get _macroKcal =>
      (_parse(_protein) ?? 0) * 4 +
      (_parse(_carbs) ?? 0) * 4 +
      (_parse(_fat) ?? 0) * 9;

  /// The kcal that will be saved, worked out from the rest when left empty.
  double? get _energy {
    if (_kcal.text.trim().isNotEmpty) return _parse(_kcal);
    return _macroKcal > 0 ? _macroKcal : null;
  }

  Nutrients? get _per100g {
    if (!_typed && _start != null) return _start;
    final kcal = _energy;
    if (kcal == null) return null;
    return Nutrients(
      kcal: kcal,
      protein: _parse(_protein) ?? 0,
      carbs: _parse(_carbs) ?? 0,
      fat: _parse(_fat) ?? 0,
      fiber: _parse(_fiber),
      sugar: _parse(_sugar),
      satFat: _parse(_satFat),
      sodiumMg: _parse(_sodium),
    ).scale(_perOne ? 100 / _weight : 1);
  }

  _Clash? get _clash {
    final n = _per100g, kcal = _energy;
    if (n == null || kcal == null) return null;
    if (n.isPlausiblePer100g) {
      final all = [_protein, _carbs, _fat].every((c) => _parse(c) != null);
      final off = _macroKcal - kcal;
      // Labels round, and fibre counts for less, so small gaps are normal.
      return _macroKcal.round() > 0 &&
              (all ? off.abs() : off) > kcal * 0.25 + 15
          ? _Clash.macrosDiffer
          : null;
    }
    return n.kcal > 905 ? _Clash.kcalTooHigh : _Clash.macrosTooHeavy;
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _tried = true);
    final n = _per100g, clash = _clash;
    if (_name.text.trim().isEmpty) {
      Feel.stop();
      return _nameFocus.requestFocus();
    }
    if (n == null) {
      Feel.stop();
      return _kcalFocus.requestFocus();
    }
    for (final (c, focus) in [
      (_grams, _gramsFocus),
      (_protein, _proteinFocus),
      (_carbs, _carbsFocus),
      (_fat, _fatFocus),
      (_fiber, _fiberFocus),
      (_sugar, _sugarFocus),
      (_satFat, _satFatFocus),
      (_sodium, _sodiumFocus),
    ]) {
      if (!_isWrong(c)) continue;
      Feel.stop();
      setState(() {
        if (c != _grams) {
          _macrosOpen = true;
        } else if (!_perOne) {
          _moreOpen = true;
        }
      });
      // The part around it may only open now.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) focus.requestFocus();
      });
      return;
    }
    if (clash != null && clash != _Clash.macrosDiffer) {
      Feel.stop();
      final box = _clashKey.currentContext;
      if (box != null) {
        await Scrollable.ensureVisible(
          box,
          alignment: 0.5,
          duration: Motion.of(context, Motion.move),
          curve: Motion.curve,
        );
      }
      return;
    }
    setState(() => _saving = true);
    try {
      final saved = await _store(n);
      Feel.success();
      if (mounted) context.pop(saved);
    } on Object {
      // The phone may be full. What was typed stays on the page.
      if (!mounted) return;
      setState(() => _saving = false);
      Feel.stop();
      showMessage(context, context.l.foodNotSaved);
    }
  }

  Future<Food> _store(Nutrients n) async {
    final changed = ref.read(ownFoodsChangedProvider.notifier);
    final foods = ref.read(foodsProvider), food = _food;
    final typedName = _name.text.trim();
    final sameMeasure = _unit == _serving?.unit && _grams.text == _shownGrams;
    final saved = await foods.saveCustom(
      id: _food?.id ?? _seed?.id,
      name: food != null && typedName == _shownName ? food.name : typedName,
      brand: _brand.text,
      per100g: n,
      servings: [
        if (sameMeasure)
          _serving!
        else if (_perOne || _hasMeasure || _parse(_grams) != null)
          Serving(_unit, _weight),
        // The form shows the first measure only. The others stay.
        for (final s in food?.servings.skip(1) ?? const <Serving>[])
          if (s.unit != _unit) s,
      ],
      kind: _kind ?? food?.ownKind,
      source: _food?.source ?? _seed?.source ?? FoodSource.user,
    );
    if (_picture case final chosen?) {
      chosen.usual ||
              chosen.photo == null &&
                  chosen.key == null &&
                  saved.id.startsWith('user:')
          ? await foods.clearPicture(saved.id)
          : await foods.setPicture(
              saved.id,
              photo: chosen.photo,
              picture: chosen.key,
            );
    }
    changed.tell(saved.id);
    return saved;
  }

  Future<void> _delete(Food food) async {
    final foods = ref.read(foodsProvider);
    final changed = ref.read(ownFoodsChangedProvider.notifier);
    await foods.archive(food.id);
    changed.tell(food.id);
    Feel.gone();
    if (!mounted) return;
    _changed = false;
    showMessage(
      context,
      context.l.foodDeleted,
      action: MessageAction(
        label: context.l.undo,
        onPressed: () async {
          await foods.unhide(food.id);
          changed.tell(food.id);
        },
      ),
    );
    context.pop();
  }

  /// Leaving never asks. The way back is in the message.
  void _leave() {
    if (!_changed || _saving) return;
    if (_texts.every((c) => c.text.trim().isEmpty)) return;
    final router = GoRouter.of(context), l = context.l, isNew = _food == null;
    // Also after a scan, which brings values of its own.
    final late = widget.seed?.onLate;
    final seed = FoodSeed._again(_seed, onLate: late, (
      food: _food,
      texts: [for (final c in _texts) c.text],
      unit: _unit,
      hasMeasure: _hasMeasure,
      perOne: _perOne,
      macrosOpen: _macrosOpen,
      moreOpen: _moreOpen,
      typed: _typed,
      kind: _kind,
      picture: _picture,
      marks: {
        for (final MapEntry(:key, :value) in _marks.entries)
          _texts.indexOf(key): value,
      },
    ));
    // This page is on its way out, maybe in the middle of a build.
    final navigator = Navigator.of(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!navigator.mounted) return;
      showMessage(
        navigator.context,
        isNew ? l.foodNotSaved : l.changesNotSaved,
        action: MessageAction(
          label: l.undo,
          onPressed: () async {
            final food = await router.push<Food>('/food/new', extra: seed);
            if (food != null) seed.onLate?.call(food);
          },
        ),
      );
    });
  }

  void _edited() => setState(() => _changed = true);

  Widget _field(
    TextEditingController c,
    String label, {
    IconData? icon,
    Color? fill,
    FocusNode? focus,
    FocusNode? next,
    String? hint,
    String? helper,
    String? error,
    bool number = true,
    bool autofocus = false,
    int length = 7,
    String unit = 'g',
    TextCapitalization capitals = TextCapitalization.none,
  }) {
    final wrong = !(_tried && number && _isWrong(c))
        ? null
        : c == _grams && _parse(c) != null
        ? context.l.weightAboveZero
        : context.l.notANumber;
    final problem = error ?? wrong;
    return TextField(
      controller: c,
      focusNode: focus,
      autofocus: autofocus,
      textCapitalization: capitals,
      keyboardType: number
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.text,
      // A long name can be read in full.
      minLines: 1,
      maxLines: number ? 1 : null,
      textInputAction: next == null
          ? TextInputAction.done
          : TextInputAction.next,
      onEditingComplete: next?.requestFocus ?? FocusScope.of(context).unfocus,
      onChanged: (t) {
        if (c == _grams && _base != null) {
          _follow();
        } else if (number && !(c == _grams && !_perOne)) {
          _typed = true;
          _base = null;
        }
        _marks.remove(c);
        _edited();
      },
      style: context.text.bodyLarge?.copyWith(height: 1.25),
      inputFormatters: [
        if (number)
          FilteringTextInputFormatter.allow(RegExp('[0-9.,]'))
        else
          FilteringTextInputFormatter.singleLineFormatter,
        LengthLimitingTextInputFormatter(length),
      ],
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icon == null || !context.wide
            ? null
            : Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: Gap.x18,
                  end: Gap.x7,
                ),
                child: Icon(icon, size: 21),
              ),
        prefixIconConstraints: const BoxConstraints(),
        fillColor: _marks.containsKey(c) ? Hue.ask : fill,
        hintText: hint,
        // The usual weight can be read without a tap on the field.
        floatingLabelBehavior: hint == null && _marks[c] == null
            ? null
            : FloatingLabelBehavior.always,
        suffixText: number ? unit : null,
        helper: switch (_marks[c]) {
          final mark? when problem == null => _markLine(mark),
          _ => helper == null ? null : Text(helper),
        },
        error: problem == null ? null : _problem(problem),
      ),
    );
  }

  Widget _markLine(_Mark mark) => SignedLine(
    AppIcons.warning,
    mark == _Mark.check ? context.l.labelCheck : context.l.labelNotRead,
    small: true,
  );

  /// A problem under a field, with a sign so that it is not only text.
  Widget _problem(String text) => ProblemLine(text, small: true);

  /// Whether the names of all [labels] can be read in full with two fields side
  /// by side in [width]. In some languages the words are too long for that.
  bool _fitInPairs(double width, List<String> labels) {
    if (context.largeText) return false;
    final style = DefaultTextStyle.of(context).style
        .merge(Theme.of(context).inputDecorationTheme.floatingLabelStyle);
    final room =
        (width - Gap.x9) / 2 - Gap.x26 * 2 - (context.wide ? Gap.x18 : 0);
    return labels.every((l) => textSize(context, l, style).width <= room);
  }

  /// Side by side, or one under the other.
  Widget _pair(bool side, Widget a, Widget b) => !side
      ? Column(spacing: Gap.x9, children: [a, b])
      : Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Gap.x9,
          children: [
            Expanded(child: a),
            Expanded(child: b),
          ],
        );

  /// What "one" is: a katori, a piece, a glass.
  Widget _measures() => Wrap(
    spacing: Gap.x7,
    // Otherwise the touch areas around the chips keep them apart.
    runSpacing: context.largeText ? Gap.x7 : 0,
    children: [
      for (final u in {
        _serving?.unit ?? PortionUnit.serving,
        ...PortionUnit.values,
      })
        if (!u.isWeight)
          ChoiceChip(
            label: Text(_capital(context.l.unit(u, 1, Units.metric))!),
            selected: u == _unit && (_perOne || _hasMeasure),
            onSelected: (_) {
              Feel.select();
              _setUnit(u);
              _showEnergy();
            },
          ),
    ],
  );

  Widget _weightField({Color? fill}) => _field(
    _grams,
    context.l.oneWeighs(_one),
    fill: fill,
    focus: _gramsFocus,
    next: _macrosOpen && _perOne ? _proteinFocus : null,
    hint: _perOne || _hasMeasure ? fmt(genericUnitGrams[_unit]!) : null,
    helper: _grams.text.isEmpty && (_perOne || _hasMeasure)
        ? context.l.usualWeight
        : null,
  );

  /// The one number the page is about, so it is set like a headline.
  Widget _energyField() {
    final l = context.l;
    final missing = _tried && _energy == null;
    final worked = _kcal.text.trim().isEmpty && _macroKcal > 0;
    // Only the big number grows less than other text.
    final phone = MediaQuery.of(context);
    Widget below(Widget text) => MediaQuery(data: phone, child: text);
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.15,
      child: Builder(
        builder: (context) => Semantics(
          label: l.energy,
          child: TextField(
            controller: _kcal,
            focusNode: _kcalFocus,
            autofocus:
                _food == null &&
                !_estimate &&
                _label == null &&
                _name.text.isNotEmpty,
            style: context.text.displaySmall,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: _perOne || _macrosOpen
                ? TextInputAction.next
                : TextInputAction.done,
            onEditingComplete: _perOne
                ? _gramsFocus.requestFocus
                : _macrosOpen
                ? _proteinFocus.requestFocus
                : _kcalFocus.unfocus,
            onChanged: (_) {
              _typed = true;
              _base = null;
              _marks.remove(_kcal);
              _edited();
            },
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp('[0-9.,]')),
              LengthLimitingTextInputFormatter(6),
            ],
            decoration: InputDecoration(
              fillColor: _marks.containsKey(_kcal) ? Hue.ask : null,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: Gap.x26,
                vertical: Gap.x18,
              ),
              hintText: worked ? fmt(_macroKcal) : '0',
              hintStyle: context.text.displaySmall?.copyWith(color: Hue.ash),
              suffix: Padding(
                padding: const EdgeInsetsDirectional.only(start: Gap.x7),
                child: Text(l.kcalUnit),
              ),
              helper: worked
                  ? below(
                      Text(l.energyWorkedOut, style: context.text.bodySmall),
                    )
                  : _marks[_kcal] == null
                  ? null
                  : below(_markLine(_marks[_kcal]!)),
              error: missing
                  ? below(
                      _problem(_isWrong(_kcal) ? l.notANumber : l.kcalNeeded),
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }

  Widget _clashBox(_Clash clash) {
    final l = context.l, grams = _perOne ? _weight : 100.0;
    final (text, action, onTap) = switch (clash) {
      _Clash.kcalTooHigh => (
        l.kcalTooHigh(fmtGrams(grams), fmt(grams * 9)),
        _perOne ? null : l.isForOne(_one),
        () => _setPerOne(true),
      ),
      _Clash.macrosTooHeavy => (l.valuesImplausible, null, null),
      _Clash.macrosDiffer => (
        l.macrosAddUp(fmt(_macroKcal), fmt(_energy!)),
        l.useKcal(fmt(_macroKcal)),
        () {
          _typed = true;
          _base = null;
          _kcal.text = '${_macroKcal.round()}';
          _edited();
        },
      ),
    };
    return Padding(
      key: _clashKey,
      padding: const EdgeInsets.only(top: Gap.x9),
      child: Semantics(
        liveRegion: true,
        container: true,
        child: AskBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Gap.x11,
            children: [
              SignedLine(AppIcons.warning, text),
              if (action != null)
                OutlinedButton(
                  style: smallPill,
                  onPressed: onTap,
                  child: Text(action),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Its picture and its name.
  List<Widget> _who() {
    final l = context.l, food = _food;
    return [
      PictureField(
        food: food,
        kind: _kindNow,
        choice: _picture,
        onChoice: (p) => setState(() {
          _picture = p;
          _changed = true;
        }),
      ),
      const SizedBox(height: Gap.x18),
      _nameRow(
        _field(
          _name,
          l.foodName,
          number: false,
          length: 80,
          capitals: TextCapitalization.sentences,
          autofocus: food == null && _label == null && _name.text.isEmpty,
          focus: _nameFocus,
          next: _kcalFocus,
          error: _tried && _name.text.trim().isEmpty ? l.nameNeeded : null,
        ),
      ),
    ];
  }

  /// Beside a table that was read stands the camera for the front.
  Widget _nameRow(Widget field) => _label == null
      ? field
      : Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Gap.x9,
          children: [
            Expanded(child: field),
            Padding(
              padding: const EdgeInsets.only(top: Gap.x7),
              child: _naming
                  ? const SizedBox.square(
                      dimension: 48,
                      child: Padding(
                        padding: EdgeInsets.all(Gap.x13),
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : CircleButton(
                      icon: AppIcons.camera,
                      label: context.l.frontPhoto,
                      onTap: _front,
                    ),
            ),
          ],
        );

  /// The energy, protein, carbs, fat and the rest.
  List<Widget> _numbers(_Clash? clash) {
    final l = context.l;
    final macros = [_protein, _carbs, _fat].any((c) => (_parse(c) ?? 0) > 0);
    return [
      Semantics(
        header: true,
        child: Eyebrow(l.energyIn, align: TextAlign.start),
      ),
      const SizedBox(height: Gap.x11),
      Segments<bool>(
        options: [
          (false, _label?.liquid ?? false ? l.hundredMl : l.hundredGrams),
          (true, l.oneOf(_one)),
        ],
        value: _perOne,
        onChanged: _setPerOne,
      ),
      Fold(
        onOpen: _pushed,
        child: _perOne
            ? Padding(
                padding: const EdgeInsets.only(top: Gap.x9),
                child: _measures(),
              )
            : null,
      ),
      const SizedBox(height: Gap.x9),
      KeyedSubtree(key: _energyKey, child: _energyField()),
      if (clash == _Clash.kcalTooHigh) _clashBox(clash!),
      Fold(
        child: _perOne
            ? Padding(
                padding: const EdgeInsets.only(top: Gap.x9),
                child: _weightField(),
              )
            : null,
      ),
      const SizedBox(height: Gap.x26),
      AccordionRow(
        roomy: true,
        title: l.macros,
        note: macros
            ? l.goalMacros(
                fmtGrams(_parse(_protein) ?? 0),
                fmtGrams(_parse(_carbs) ?? 0),
                fmtGrams(_parse(_fat) ?? 0),
              )
            : l.optional,
        open: _macrosOpen,
        onToggle: () => setState(() => _macrosOpen = !_macrosOpen),
        child: LayoutBuilder(
          builder: (context, box) {
            final side = _fitInPairs(box.maxWidth, [
              l.protein,
              l.carbs,
              l.fatName,
              l.fiber,
              l.sugar,
              l.sodium,
            ]);
            return Column(
              spacing: Gap.x9,
              children: [
                _pair(
                  side,
                  _field(
                    _protein,
                    l.protein,
                    icon: AppIcons.protein,
                    fill: Hue.white,
                    focus: _proteinFocus,
                    next: _carbsFocus,
                  ),
                  _field(
                    _carbs,
                    l.carbs,
                    icon: AppIcons.carbs,
                    fill: Hue.white,
                    focus: _carbsFocus,
                    next: _fatFocus,
                  ),
                ),
                _pair(
                  side,
                  _field(
                    _fat,
                    l.fatName,
                    icon: AppIcons.fat,
                    fill: Hue.white,
                    focus: _fatFocus,
                    next: _fiberFocus,
                  ),
                  _field(
                    _fiber,
                    l.fiber,
                    icon: AppIcons.fibre,
                    fill: Hue.white,
                    focus: _fiberFocus,
                    next: _satFatFocus,
                  ),
                ),
                _field(
                  _satFat,
                  l.satFat,
                  fill: Hue.white,
                  focus: _satFatFocus,
                  next: _sugarFocus,
                ),
                _pair(
                  side,
                  _field(
                    _sugar,
                    l.sugar,
                    fill: Hue.white,
                    focus: _sugarFocus,
                    next: _sodiumFocus,
                  ),
                  _field(
                    _sodium,
                    l.sodium,
                    fill: Hue.white,
                    focus: _sodiumFocus,
                    unit: 'mg',
                  ),
                ),
              ],
            );
          },
        ),
      ),
      if (clash != null && clash != _Clash.kcalTooHigh) _clashBox(clash),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l, food = _food, clash = _clash, label = _label;
    // Kept as long as the page, for the front of a packet.
    if (label != null) ref.watch(labelReaderProvider);
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) _leave();
      },
      child: AppPage(
        title: food == null ? l.newFood : l.editFood,
        actions: [
          // Another food is hidden on its page, not deleted.
          if (food != null && food.id.startsWith('user:'))
            CircleButton(
              icon: AppIcons.delete,
              label: l.delete,
              onTap: () => _delete(food),
            ),
        ],
        // Black: it saves a food, not a meal.
        action: FilledButton(onPressed: _save, child: Text(l.saveFood)),
        body: PageBody(
          children: [
            // One child, so that no field is taken down while it scrolls away.
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_estimate) ...[
                  AskBox(child: Text(l.aiEstimateNote)),
                  const SizedBox(height: Gap.x18),
                ],
                if (label != null) ...[
                  if (_seed?.tablePhoto case final photo?) ...[
                    TablePhoto(photo),
                    const SizedBox(height: Gap.x13),
                  ],
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      _marks.isEmpty
                          ? l.labelCompare
                          : l.labelDoubts(_marks.length),
                      style: context.text.titleSmall,
                    ),
                  ),
                  const SizedBox(height: Gap.x18),
                  ..._numbers(clash),
                  const SizedBox(height: Gap.x26),
                  ..._who(),
                ] else ...[
                  if (food == null && !_estimate && _seed?.id == null) ...[
                    RowTile(
                      icon: context.largeText ? null : AppIcons.barcode,
                      title: l.scanTitle,
                      note: l.scanRowNote,
                      onTap: _scan,
                    ),
                    const SizedBox(height: Gap.x18),
                  ],
                  ..._who(),
                  const SizedBox(height: Gap.x26),
                  ..._numbers(clash),
                ],
                const SizedBox(height: Gap.x7),
                AccordionRow(
                  roomy: true,
                  title: l.foodKind,
                  note: l.foodKindName(_kindNow),
                  open: _kindOpen,
                  onToggle: () => setState(() => _kindOpen = !_kindOpen),
                  child: Wrap(
                    spacing: Gap.x7,
                    runSpacing: context.largeText ? Gap.x7 : 0,
                    children: [
                      for (final k in FoodKind.values)
                        ChoiceChip(
                          label: Text(l.foodKindName(k)),
                          selected: k == _kindNow,
                          onSelected: (_) {
                            Feel.select();
                            setState(() {
                              _kind = k;
                              _changed = true;
                            });
                          },
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: Gap.x7),
                AccordionRow(
                  roomy: true,
                  title: _perOne ? l.brand : l.brandAndMeasure,
                  note: _brand.text.trim().isEmpty
                      ? l.optional
                      : _brand.text.trim(),
                  open: _moreOpen,
                  onToggle: () => setState(() => _moreOpen = !_moreOpen),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: Gap.x9,
                    children: [
                      _field(
                        _brand,
                        l.brand,
                        number: false,
                        length: 60,
                        fill: Hue.white,
                        capitals: TextCapitalization.words,
                      ),
                      if (!_perOne) ...[
                        Padding(
                          padding: const EdgeInsets.only(top: Gap.x9),
                          child: Text(
                            l.usualMeasure,
                            style: context.text.titleSmall,
                          ),
                        ),
                        _measures(),
                        if (_hasMeasure || _grams.text.isNotEmpty)
                          _weightField(fill: Hue.white),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The photo of the nutrition table, which opens large with a tap.
class TablePhoto extends StatelessWidget {
  const TablePhoto(this.photo, {super.key});

  final Uint8List photo;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: context.l.labelPhotoOpen,
    child: Pressable(
      borderRadius: Radii.card,
      color: Hue.bone,
      onTap: () => Navigator.of(context)
          .push(MaterialPageRoute<void>(builder: (_) => _LargePhoto(photo))),
      child: Container(
        constraints: const BoxConstraints(maxHeight: 260),
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(borderRadius: Radii.card),
        foregroundDecoration: const BoxDecoration(
          borderRadius: Radii.card,
          border: Border.fromBorderSide(hairline),
        ),
        child: Image.memory(
          photo,
          fit: BoxFit.contain,
          gaplessPlayback: true,
          excludeFromSemantics: true,
        ),
      ),
    ),
  );
}

class _LargePhoto extends StatelessWidget {
  const _LargePhoto(this.photo);

  final Uint8List photo;

  @override
  Widget build(BuildContext context) => AppPage(
    title: context.l.labelPhoto,
    body: InteractiveViewer(
      maxScale: 6,
      child: Center(
        child: Image.memory(photo, semanticLabel: context.l.labelPhoto),
      ),
    ),
  );
}
