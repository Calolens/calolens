import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../core/text.dart';
import 'picture_pack.dart';

/// Looks for the picture of the article with the name of a food in the English
/// Wikipedia. Only that name is sent.
///
/// Nobody checks what comes back, so it is strict: the title of the article has
/// to say the same as the name of the food, and its short description has to be
/// about something to eat. "Chicken" is a bird there, so it gets no picture.
class Wikipedia {
  Wikipedia(this._dio);

  final Dio _dio;

  static const width = 330;
  static const _mostBytes = 1000 * 1000;

  /// Wikimedia asks programs to say who they are and where to reach the maker.
  static const agent =
      'CaloLens/$appVersion (https://github.com/Calolens/calolens)';

  /// Null when there is no picture that fits. Throws when the answer did not
  /// come, so that it can be tried again.
  Future<FoodPicture?> find(String food) async {
    final words = searchWords(food);
    if (words.isEmpty) return null;
    final found = await _ask('en.wikipedia.org', {
      'titles': words,
      'redirects': '1',
      'prop': 'pageimages|description',
      'piprop': 'name',
      'pilicense': 'free',
    });
    final file = [
      for (final p in found)
        if (p
            case {
              'title': final String title,
              'description': final String about,
              'pageimage': final String image,
            }
            when fits(food, words, title, about) &&
                !image.toLowerCase().endsWith('.svg'))
          image,
    ].firstOrNull;
    if (file == null) return null;

    final files = await _ask('commons.wikimedia.org', {
      'titles': 'File:$file',
      'prop': 'imageinfo',
      'iiprop': 'url|extmetadata',
      'iiurlwidth': '$width',
      'iiextmetadatafilter': 'Artist|Attribution|LicenseShortName',
    });
    final info = files.firstOrNull?['imageinfo'];
    if (info is! List || info.firstOrNull is! Map) return null;
    final about = info.first as Map<Object?, Object?>;
    final page = creditPage(about['descriptionurl']);
    final address = Uri.tryParse('${about['thumburl']}');
    final licence = _said(about, 'LicenseShortName');
    final author = _said(about, 'Attribution') ?? _said(about, 'Artist');
    if (page == null ||
        address == null ||
        !address.isScheme('https') ||
        !address.host.endsWith('.wikimedia.org') ||
        licence == null ||
        author == null) {
      return null;
    }
    final bytes = await _dio.getUri<List<int>>(
      address,
      options: Options(
        responseType: ResponseType.bytes,
        headers: {'User-Agent': agent},
      ),
    );
    final data = Uint8List.fromList(bytes.data ?? const []);
    return isPicture(data) && data.length <= _mostBytes
        ? FoodPicture(bytes: data, author: author, licence: licence, page: page)
        : null;
  }

  Future<List<Map<Object?, Object?>>> _ask(
    String host,
    Map<String, String> question,
  ) async {
    final r = await _dio.getUri<Object?>(
      Uri.https(host, '/w/api.php', {
        'action': 'query',
        'format': 'json',
        ...question,
      }),
      options: Options(headers: {'User-Agent': agent}),
    );
    return switch (r.data) {
      {'query': {'pages': final Map<Object?, Object?> pages}} => [
        ...pages.values.whereType<Map<Object?, Object?>>(),
      ],
      _ => [],
    };
  }

  /// A field without its markup, or null when it is empty or too long to show.
  static String? _said(Map<Object?, Object?> info, String name) {
    if (info case {'extmetadata': final Map<Object?, Object?> all}) {
      if (all[name] case {'value': final String value}) {
        final text = value
            .replaceAll(RegExp('<[^>]*>'), '')
            .replaceAll('&amp;', '&')
            .replaceAll('&#039;', "'")
            .replaceAll('&quot;', '"')
            .replaceAll(RegExp(r'\s+'), ' ')
            .trim();
        if (text.isNotEmpty && text.length <= 80) return text;
      }
    }
    return null;
  }
}

/// A JPEG, PNG or WebP by its first bytes.
bool isPicture(Uint8List d) =>
    d.length > 12 &&
    (d[0] == 0xff && d[1] == 0xd8 ||
        d[0] == 0x89 && d[1] == 0x50 ||
        d[0] == 0x52 && d[1] == 0x49 && d[8] == 0x57);

/// Names in the USDA list begin with the group: "Cheese, cheddar". The kind
/// alone is enough for some, and "almonds" is no "nuts almonds".
const _groups = {
  'cheese': true,
  'beans': true,
  'bread': true,
  'oil': true,
  'flour': true,
  'juice': true,
  'soup': true,
  'sauce': true,
  'nuts': false,
  'seeds': false,
  'fish': false,
  'spices': false,
  'crustaceans': false,
  'mollusks': false,
  'beverages': false,
  'candies': false,
  'snacks': false,
};

/// How a food was sold or cooked, which is no part of its name.
const _states = {
  'raw',
  'cooked',
  'boiled',
  'canned',
  'dried',
  'dry',
  'fresh',
  'frozen',
  'whole',
  'with',
  'without',
  'prepared',
  'baked',
  'fried',
  'roasted',
  'all',
  'mixed',
  'commercial',
  'ns',
};

/// Made into something that looks different: french fries are no picture of a
/// potato.
const _changed = {
  'fried',
  'french',
  'chips',
  'juice',
  'powder',
  'powdered',
  'flour',
  'dried',
  'dehydrated',
  'pie',
  'sauce',
  'soup',
  'oil',
  'leaves',
  'seeds',
  'seed',
  'peel',
  'skin',
  'bran',
  'puree',
  'paste',
  'syrup',
  'candied',
  'bread',
  'cake',
  'salad',
  'greens',
  'concentrate',
  'mix',
  'substitute',
};

/// What may stand after the name without making it another food: "Bagels,
/// plain", but not "Tea, bubble".
const _same = {
  'plain',
  'ripe',
  'salted',
  'unsalted',
  'sweetened',
  'unsweetened',
  'regular',
  'nfs',
  'from',
  'made',
  'no',
  'low',
  'reduced',
};

/// Not a food but a shelf in the shop.
const _shelves = {'fast foods', 'snack', 'candy', 'sweets', 'babyfood'};

/// What to look for: "Bananas" for "Bananas, raw", "cheddar cheese" for
/// "Cheese, cheddar". Empty when a picture would mislead.
String searchWords(String food) {
  final parts = [
    for (final p
        in food.replaceAll(RegExp(r'\([^)]*\)'), '').toLowerCase().split(','))
      if (p.trim().isNotEmpty) p.trim(),
  ];
  if (parts.isEmpty) return '';
  final keep = _groups[parts.first];
  if (parts
      .skip(keep == null ? 1 : 2)
      .any((p) => p.split(RegExp('[ -]')).any(_changed.contains))) {
    return '';
  }
  if (keep == null) {
    final kind = parts.length == 1 ? null : parts[1].split(' ').first;
    return _shelves.contains(parts.first) ||
            kind != null && !_states.contains(kind) && !_same.contains(kind)
        ? ''
        : parts.first;
  }
  if (parts.length == 1 || parts[1].split(' ').any(_states.contains)) return '';
  return keep ? '${parts[1]} ${parts.first}' : parts[1];
}

/// Words that a description of something to eat or drink contains.
final _eaten = RegExp(
  r'\b(foods?|foodstuff|dish(es)?|fruits?|(flat)?bread|sweet|dessert|snack|'
  'drink|beverage|cheese|vegetables?|soup|stew|confection(ery)?|edible|sauce|'
  'pastry|nuts?|spice|legume|pulse|cereal|grain|condiment|beans?|curry|noodles?|'
  'pasta|dairy|cookie|biscuit|cake|sweetener|seasoning|sandwich|salad|berry|'
  r'culinary|spread|juice|porridge|candy|chocolate|sausage|yogurt)\b',
  caseSensitive: false,
);

/// Shops and makers have a logo and no picture of their food.
final _sold = RegExp(
  r'\b(chain|company|brand|restaurants?|corporation|manufacturer)\b',
  caseSensitive: false,
);

/// Whether an article called [title] is about [food], which was looked for with
/// [words]. "Cheddar" is right for "cheddar cheese", but "Rice" is not for
/// "white rice".
bool fits(String food, String words, String title, String about) {
  final named = _words(title.replaceAll(RegExp(r'\([^)]*\)'), ''));
  return named.isNotEmpty &&
      _words(food).containsAll(named) &&
      // The one group that people leave out.
      named.containsAll(_words(words).difference(const {'cheese'})) &&
      _eaten.hasMatch(about) &&
      !_sold.hasMatch(about);
}

/// The words of [text] in the singular, so that "Bananas" is a "Banana".
Set<String> _words(String text) => {
  for (final m in RegExp('[a-z]+').allMatches(text.toLowerCase()))
    switch (m[0]!) {
      final w when w.length > 4 && w.endsWith('ies') =>
        '${w.substring(0, w.length - 3)}y',
      final w when w.endsWith('oes') => w.substring(0, w.length - 2),
      final w when w.length > 3 && w.endsWith('s') && !w.endsWith('ss') =>
        w.substring(0, w.length - 1),
      final w => w,
    },
};
