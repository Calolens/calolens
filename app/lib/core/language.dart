import 'package:ai_core/ai_core.dart' show SarvamProvider;
import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_custom.dart';
import 'package:intl/date_symbols.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'dates.dart';
import 'state.dart';

/// A language of the app.
class AppLanguage {
  const AppLanguage(
    this.code,
    this.name,
    this.english, {
    this.summaries,
    this.like,
    this.beta = false,
  });

  final String code;

  /// As its speakers write it.
  final String name;
  final String english;

  /// The code for AI summaries and the voice. Null when they do not cover it.
  final String? summaries;

  /// Flutter has no words of its own in this language, such as "Next month" for
  /// screen readers. It uses those of this one, and its direction.
  final String? like;

  /// The translation probably has more mistakes.
  final bool beta;

  Locale get locale => Locale(code);
}

/// English and the 22 languages of the Eighth Schedule of the Constitution of
/// India, by their English names.
const appLanguages = [
  AppLanguage('en', 'English', 'English', summaries: 'en-IN'),
  AppLanguage('as', 'অসমীয়া', 'Assamese'),
  AppLanguage('bn', 'বাংলা', 'Bengali', summaries: 'bn-IN'),
  AppLanguage('brx', 'बर’', 'Bodo', like: 'hi', beta: true),
  AppLanguage('doi', 'डोगरी', 'Dogri', like: 'hi', beta: true),
  AppLanguage('gu', 'ગુજરાતી', 'Gujarati', summaries: 'gu-IN'),
  AppLanguage('hi', 'हिन्दी', 'Hindi', summaries: 'hi-IN'),
  AppLanguage('kn', 'ಕನ್ನಡ', 'Kannada', summaries: 'kn-IN'),
  AppLanguage('ks', 'کٲشُر', 'Kashmiri', like: 'ur', beta: true),
  AppLanguage('kok', 'कोंकणी', 'Konkani', like: 'mr', beta: true),
  AppLanguage('mai', 'मैथिली', 'Maithili', like: 'hi', beta: true),
  AppLanguage('ml', 'മലയാളം', 'Malayalam', summaries: 'ml-IN'),
  AppLanguage('mni', 'ꯃꯩꯇꯩꯂꯣꯟ', 'Manipuri', like: 'en', beta: true),
  AppLanguage('mr', 'मराठी', 'Marathi', summaries: 'mr-IN'),
  AppLanguage('ne', 'नेपाली', 'Nepali'),
  AppLanguage('or', 'ଓଡ଼ିଆ', 'Odia', summaries: 'od-IN'),
  AppLanguage('pa', 'ਪੰਜਾਬੀ', 'Punjabi', summaries: 'pa-IN'),
  AppLanguage('sa', 'संस्कृतम्', 'Sanskrit', like: 'hi', beta: true),
  AppLanguage('sat', 'ᱥᱟᱱᱛᱟᱲᱤ', 'Santali', like: 'en', beta: true),
  AppLanguage('sd', 'सिन्धी', 'Sindhi', like: 'hi', beta: true),
  AppLanguage('ta', 'தமிழ்', 'Tamil', summaries: 'ta-IN'),
  AppLanguage('te', 'తెలుగు', 'Telugu', summaries: 'te-IN'),
  AppLanguage('ur', 'اردو', 'Urdu'),
];

AppLanguage languageOf(String code) =>
    appLanguages.firstWhere((a) => a.code == code);

/// The name of a summary language, as its speakers write it.
String summaryName(String code) => appLanguages
    .firstWhere(
      (a) => a.summaries == code,
      orElse: () => AppLanguage(
        code,
        SarvamProvider.summaryLanguages[code] ?? code,
        code,
      ),
    )
    .name;

/// The languages of the phone, the best first.
class PhoneLanguages extends Notifier<List<Locale>>
    with WidgetsBindingObserver {
  @override
  List<Locale> build() {
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() => WidgetsBinding.instance.removeObserver(this));
    return WidgetsBinding.instance.platformDispatcher.locales;
  }

  @override
  void didChangeLocales(List<Locale>? locales) =>
      state = locales ?? WidgetsBinding.instance.platformDispatcher.locales;
}

final phoneLanguagesProvider = NotifierProvider<PhoneLanguages, List<Locale>>(
  PhoneLanguages.new,
);

/// The language the app is in: the chosen one, or the first of the phone's that
/// it has.
final appLanguageProvider = Provider<AppLanguage>((ref) {
  final chosen = ref.watch(settingsProvider.select((s) => s.appLanguage));
  return _firstOf([
    ?chosen,
    for (final l in ref.watch(phoneLanguagesProvider)) l.languageCode,
  ]);
});

AppLanguage _firstOf(Iterable<String> codes) {
  for (final code in codes) {
    for (final a in appLanguages) {
      if (a.code == code) return a;
    }
  }
  return appLanguages.first;
}

/// The language before the settings are open.
AppLanguage phoneLanguage() => _firstOf([
  for (final l in WidgetsBinding.instance.platformDispatcher.locales)
    l.languageCode,
]);

/// The code of the language for AI summaries. It follows the app until one is
/// chosen, and is English where there are no summaries in that language.
final summaryLanguageProvider = Provider<String>(
  (ref) =>
      ref.watch(settingsProvider.select((s) => s.language)) ??
      ref.watch(appLanguageProvider).summaries ??
      'en-IN',
);

/// Everything a page needs to show words and dates in every language of the
/// app.
final localizationDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
  for (final d in GlobalMaterialLocalizations.delegates) _Like(d),
  const _Dates(),
];

/// Flutter's own words, in the closest language that it has.
class _Like extends LocalizationsDelegate<dynamic> {
  const _Like(this._real);

  final LocalizationsDelegate<dynamic> _real;

  @override
  Type get type => _real.type;

  static String? _of(Locale l) =>
      appLanguages.where((a) => a.code == l.languageCode).firstOrNull?.like;

  @override
  bool isSupported(Locale locale) => _of(locale) != null;

  @override
  Future<dynamic> load(Locale locale) => _real.load(Locale(_of(locale)!));

  @override
  bool shouldReload(_Like old) => false;
}

class _DateNames {
  const _DateNames();
}

/// Makes dates work in every language. It comes after Flutter's own, which
/// bring the names of most of them.
class _Dates extends LocalizationsDelegate<_DateNames> {
  const _Dates();

  static var _done = false;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<_DateNames> load(Locale locale) {
    if (!_done) {
      _done = true;
      for (final MapEntry(key: code, value: names) in dateNames.entries) {
        final like = languageOf(code).like!;
        initializeDateFormattingCustom(
          locale: code,
          symbols: DateSymbols.deserializeFromMap({
            ...DateFormat('', like).dateSymbols.serializeToMap(),
            'NAME': code,
            ...names,
          }),
          // The two forms that differ from language to language.
          patterns: const {'E': 'ccc', 'jm': 'h:mm a'},
        );
      }
      // Flutter has the English letters for the days in Urdu.
      const days = ['ا', 'پ', 'م', 'ب', 'ج', 'ج', 'ہ'];
      final urdu = DateFormat('', 'ur').dateSymbols;
      urdu.NARROWWEEKDAYS = days;
      urdu.STANDALONENARROWWEEKDAYS = days;
      // In these languages it shortens the halves of the day to a letter or a
      // syllable, such as "2:00 p", which nobody reads as a time.
      for (final code in const ['kn', 'mr', 'or', 'te', 'ur']) {
        DateFormat('', code).dateSymbols.AMPMS = const ['AM', 'PM'];
      }
      // All numbers in the app are written with 0 to 9, so dates are too.
      for (final a in appLanguages) {
        DateFormat.useNativeDigitsByDefaultFor(a.code, false);
      }
    }
    return SynchronousFuture(const _DateNames());
  }

  @override
  bool shouldReload(_Dates old) => false;
}
