import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/widgets.dart';

import '../../core/icons.dart';
import '../../core/language.dart';
import '../../core/state.dart';
import '../../l10n/app_localizations.dart';

/// The guides of the app, in the order they are best read.
enum GuideId {
  both(AppIcons.bodyFat),
  calories(AppIcons.fire),
  protein(AppIcons.protein),
  carbsFat(AppIcons.carbs),
  around(AppIcons.timer),
  training(AppIcons.plan),
  cardio(AppIcons.steps),
  sleep(AppIcons.sleep),
  supplements(AppIcons.pill),
  progress(AppIcons.scales);

  const GuideId(this.icon);

  final IconData icon;

  static GuideId? parse(String? name) =>
      values.where((g) => g.name == name).firstOrNull;

  String get path => '/guides/$name';

  String title(AppLocalizations l) => switch (this) {
    both => l.guideBoth,
    calories => l.guideCalories,
    protein => l.guideProtein,
    carbsFat => l.guideCarbsFat,
    around => l.guideAround,
    training => l.guideTraining,
    cardio => l.guideCardio,
    sleep => l.guideSleep,
    supplements => l.guideSupplements,
    progress => l.guideProgress,
  };
}

/// The languages that have their own text of the guides, as their buttons
/// stand.
const guideLanguages = {'en', 'hi'};

/// What a guide is made of. The text files say it with one sign at the start
/// of a line: `>` the main point, `##` a heading, `-` a point of a list, `!` a
/// warning, `=` a study, and `:` a drawing or a table.
sealed class GuidePart {
  const GuidePart();
}

class GuideHeading extends GuidePart {
  const GuideHeading(this.text);
  final String text;
}

class GuideText extends GuidePart {
  const GuideText(this.text);
  final String text;
}

class GuidePoint extends GuidePart {
  const GuidePoint(this.text);
  final String text;
}

class GuideWarning extends GuidePart {
  const GuideWarning(this.text);
  final String text;
}

/// What a table of foods is about.
enum FoodValue { protein, fat, carbs, fibre, kcal }

/// Foods with an amount. Their numbers come from the food table of the app.
class GuideFoods extends GuidePart {
  const GuideFoods(this.value, this.rows);
  final FoodValue value;
  final List<({String id, double grams, String name})> rows;
}

/// Amounts beside each other, with the words the text gives them.
class GuideBars extends GuidePart {
  const GuideBars(this.rows);
  final List<({String name, double value, String says})> rows;
}

/// Steps that follow each other.
class GuideSteps extends GuidePart {
  const GuideSteps(this.steps);
  final List<String> steps;
}

enum GuideArt { sameWeight, average }

class GuideDrawing extends GuidePart {
  const GuideDrawing(this.art, this.words);
  final GuideArt art;
  final List<String> words;
}

typedef Study = ({String title, String where, Uri page, String found});

class Guide {
  const Guide({required this.key, required this.parts, required this.studies});

  /// Reads the text file of a guide. A line it does not understand is an
  /// error, so that no sign of the format ever reaches a reader.
  factory Guide.parse(String source) {
    final parts = <GuidePart>[];
    final studies = <Study>[];
    var key = '';
    List<String> cells(String s) =>
        s.split('|').map((c) => c.trim()).toList(growable: false);
    for (final raw in source.split('\n')) {
      // A number stays on one line with its unit.
      final line = raw.trim().replaceAllMapped(
        RegExp(r'(\d) (?=(g|kg|kcal|cm)(\W|$))'),
        (m) => '${m[1]}\u00a0',
      );
      if (line.isEmpty) continue;
      final space = line.indexOf(' ');
      final sign = space < 0 ? line : line.substring(0, space);
      final rest = space < 0 ? '' : line.substring(space + 1).trim();
      switch (sign) {
        case '>':
          key = rest;
        case '##':
          parts.add(GuideHeading(rest));
        case '-':
          parts.add(GuidePoint(rest));
        case '!':
          parts.add(GuideWarning(rest));
        case '=':
          final c = cells(rest);
          studies.add((
            title: c[0],
            where: c[1],
            page: Uri.parse(c[2]),
            found: c[3],
          ));
        case ':foods':
          parts.add(GuideFoods(FoodValue.values.byName(rest), []));
        case ':food':
          final c = cells(rest);
          (parts.last as GuideFoods).rows.add((
            id: c[0],
            grams: double.parse(c[1]),
            name: c[2],
          ));
        case ':bars':
          parts.add(GuideBars([]));
        case ':bar':
          final c = cells(rest);
          (parts.last as GuideBars).rows.add((
            name: c[0],
            value: double.parse(c[1]),
            says: c[2],
          ));
        case ':steps':
          parts.add(GuideSteps(cells(rest)));
        case ':draw':
          final c = cells(rest);
          parts.add(GuideDrawing(GuideArt.values.byName(c[0]), c.sublist(1)));
        case _ when sign.startsWith(':') || sign.startsWith('#'):
          throw FormatException('Unknown sign in a guide', line);
        default:
          parts.add(GuideText(line));
      }
    }
    return Guide(key: key, parts: parts, studies: studies);
  }

  /// The most important thing of the guide.
  final String key;
  final List<GuidePart> parts;
  final List<Study> studies;

  /// At about 200 words a minute, never less than one.
  int get minutes {
    final words = [
      key,
      for (final p in parts)
        switch (p) {
          GuideHeading(:final text) ||
          GuideText(:final text) ||
          GuidePoint(:final text) ||
          GuideWarning(:final text) => text,
          GuideSteps(:final steps) => steps.join(' '),
          _ => '',
        },
    ].join(' ').split(RegExp(r'\s+')).length;
    return (words / 200).ceil();
  }
}

/// The code of the language the guides are read in: the chosen one, that of the
/// app when they are written in it, or English.
final guideLanguageProvider = Provider<String>((ref) {
  final chosen = ref.watch(settingsProvider.select((s) => s.guideLanguage));
  final app = ref.watch(appLanguageProvider).code;
  return [chosen, app].firstWhere(guideLanguages.contains, orElse: () => 'en')!;
});

final guideProvider = FutureProvider.autoDispose.family<Guide, GuideId>((
  ref,
  id,
) async {
  final code = ref.watch(guideLanguageProvider);
  return Guide.parse(
    await rootBundle.loadString('assets/guides/$code/${id.name}.txt'),
  );
});
