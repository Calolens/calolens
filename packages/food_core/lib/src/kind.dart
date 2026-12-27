/// What a food is, roughly, so that a list can show a sign beside its name.
enum FoodKind {
  flatbread,
  bread,
  grain,
  curry,
  meat,
  fish,
  egg,
  dairy,
  vegetable,
  fruit,
  nut,
  sweet,
  snack,
  fastFood,
  hotDrink,
  drink,
  fat,
  other;

  /// Works out the kind from an English name such as "Dal tadka" or "Fish,
  /// tuna, canned in oil". The food data itself has no kinds.
  ///
  /// The part before the first comma says what the food is, and the rest only
  /// describes it, so the rest is read only when the first part says nothing.
  static FoodKind of(String name) {
    final text = name.toLowerCase().replaceAll(_aside, ' ');
    return _find(text.split(',').first) ?? _find(text) ?? other;
  }

  static FoodKind? _find(String text) {
    for (final (kind, words) in _rules) {
      if (words.hasMatch(text)) return kind;
    }
    return null;
  }
}

/// "with sugar", "in oil" and brackets do not change what a food is.
final _aside = RegExp(
  r'\([^)]*\)|\b(with(out)?|made (with|from)|in|no|added|free of) (added )?'
  r'(?:unsalted |salted |rapeseed |corn |sunflower |vegetable |blended |olive )?'
  r'(sugar|oil|ghee|salt|fat|butter|milk|water|syrup|juice)\b',
);

RegExp _any(String words) =>
    RegExp('\\b(?:${words.replaceAll(RegExp(r'\s*\n\s*'), '')})(?:e?s)?\\b');

/// The first match wins, so a dish stands above what it is made of: "Chicken
/// biryani" is rice, and "Peanut butter" is a nut.
final List<(FoodKind, RegExp)> _rules = [
  (FoodKind.other, RegExp(r'^(?:spices|leavening agents|salt)\b')),
  (FoodKind.sweet, _any('ice cream')),
  (FoodKind.dairy, _any('raita|(?:almond|oat|rice|soy|coconut) milk')),
  (FoodKind.fat, _any(r'(?:^|[a-z]+ )oil(?= *$)|ghee(?= *$)|^oil')),
  (
    FoodKind.fastFood,
    _any('''
sandwich|sandwiche|burger|hamburger|cheeseburger|pizza|calzone|hot ?dog|taco|
burrito|quesadilla|enchilada|fajita|gordita|chimichanga|tostada|nacho|wrap|
hot pocket|lean pocket|fast food|slider|frankfurter on bun|submarine'''),
  ),
  (
    FoodKind.hotDrink,
    _any('coffee(?! *(?:cake|creamer|substitute))|tea|chai|hot chocolate'),
  ),
  (
    FoodKind.snack,
    _any('''
chip|crisps|samosa|pakora|pakoda|bajji|onion bhaji|vada|bonda|dhokla|murukku|
chakli|sev|bhel puri|pani puri|popcorn|pretzel|cracker|rice cake|
french fr(?:y|ie)|frie|papad|pappadam|snack|egg roll|onion ring|tater tot|
potato (?:tot|puff|stick|skin)|(?<!cream )puff|granola bar|nutrition bar|formulated bar|
breakfast bar|taquito|wonton|dumpling|momo|spring roll|pazham pori'''),
  ),
  (
    FoodKind.sweet,
    _any('''
(?:snack |cup|cheese|coffee ?|short)?cake|cookie|candy|candie|ice cream|
ice-cream|gelato|sherbet|sorbet|popsicle|fudgesicle|frozen novelty|
frozen novelties|frozen yogurt|pie|pudding|dessert|doughnut|donut|danish|
pastry|pastrie|cobbler|strudel|tart|brownie|eclair|cream puff|frosting|topping|
fudge|chocolate(?! *(?:milk|drink|beverage|shake|syrup))|sugar|syrup|honey|
molasses|jam|jelly|jellie|marmalade|preserves|sweetener|halwa|ladoo|laddu|
jamun|kheer|payasam|barfi|burfi|jalebi|rasgulla|rasmalai|peda|kulfi|mysore pak|
custard|flan|gelatin|chewing gum|marshmallow|caramel|dulce de leche|jaggery|
sweet rolls?|turnover|fritter|yokan'''),
  ),
  (
    FoodKind.drink,
    _any(
      '''
juice|drink|beverage|water(?! *(?:convolvulus|ches))|soda|cola|beer|wine|liqueur|whiskey|vodka|rum|gin|
cocktail(?<!fruit cocktail)|lassi|buttermilk|chaas|(?:milk ?)?shake|smoothie|
lemonade|nectar|sharbat|sherbat|kombucha|eggnog|cocoa|malted|horlicks|margarita|martini|
mojito|tequila|sangria|scotch|brandy|(?:chocolate|strawberry|flavou?red) milk|energy drink|sports drink|cider''',
    ),
  ),
  (FoodKind.curry, _any('soup|stew|chili|chowder|broth|bouillon|gravy|bisque')),
  (
    FoodKind.flatbread,
    _any('''
roti|chapati|chapathi|phulka|paratha|parotta|porotta|naan|kulcha|poori|puri|
bhatura|dosa|dosai|uttapam|appam|idli|chilla|cheela|pathiri|thepla|bhakri|
tortilla|pancake|crepe|waffle|pita|french toast|frybread|adai|pesarattu'''),
  ),
  (
    FoodKind.grain,
    _any('''
rice|biryani|biriyani|pulao|pilaf|khichdi|pongal|poha|upma|puttu|idiyappam|
noodle|pasta|macaroni|spaghetti|lasagna|ravioli|tortellini|vermicelli|semiya|
lo mein|chow mein|pad thai|ramen|gnocchi|manicotti|stuffed shell|cereal|
oat|oatmeal|granola|muesli|porridge|congee|grit|cream of wheat|flour|semolina|
rava|sooji|quinoa|millet|ragi|bajra|jowar|sorghum|barley|bulgur|couscous|
buckwheat|amaranth grain|teff|spelt|wheat|rye|cornmeal|cornstarch|hominy|
corn grain|sushi|bran|farro|triticale|polenta|starch'''),
  ),
  (
    FoodKind.bread,
    _any('''
bread|toast|bun|bagel|roll|muffin|croissant|biscuit|breadstick|pav(?! *bhaji)|rusk|
crouton|scone|focaccia|cornbread|garlic bread|melba|zwieback|popover|
stuffing|english muffin|corn pone|crust|pie shell'''),
  ),
  (
    FoodKind.egg,
    _any('egg|omelet|omelette|frittata|egg white|egg yolk|souffle'),
  ),
  (
    FoodKind.fish,
    _any(
      '''
fish|seafood|shellfish|tuna|salmon|sardine|mackerel|cod|trout|tilapia|
anchovy|anchovie|herring|halibut|catfish|shrimp|prawn|crab|lobster|crayfish|
mollusk|crustacean|clam|oyster|scallop|mussel|squid|calamari|octopus|caviar|
roe|swordfish|snapper|sea bass|bass|mahi mahi|eel|flounder|sole|haddock|
perch|pollock|carp|grouper|smelt|rohu|hilsa|pomfret|karimeen|meen|gefilte|surimi''',
    ),
  ),
  (
    FoodKind.nut,
    _any('''
nut|peanut|almond|cashew|walnut|pistachio|pecan|hazelnut|macadamia|chestnut|
seed|tahini|trail mix'''),
  ),
  (FoodKind.vegetable, _any('drumstick (?:leave|leaf|pod)')),
  (
    FoodKind.meat,
    _any('''
chicken|beef|pork|lamb|mutton|goat|veal|turkey|duck|goose|ham|bacon|sausage|
salami|bologna|pepperoni|frankfurter|bratwurst|kielbasa|knackwurst|liverwurst|
beerwurst|mortadella|pastrami|pate|meat|meatball|meatloaf|steak|keema|kebab|
kabab|tikka|liver|venison|deer|bison|buffalo|elk|moose|caribou|bear|rabbit|
quail|pheasant|ostrich|emu|squab|dove|poultry|cornish game hen|guinea hen|
luncheon|spam|scrapple|thuringer|barbecue|seal|sea lion|walrus|whale|squirrel|
beaver|turtle|frog leg|headcheese|bockwurst|wiener|oscar mayer|jerky|chorizo|
game|adobo|gyro|corn dog'''),
  ),
  (FoodKind.curry, _any('curry|kurma|korma|chutney')),
  (
    FoodKind.vegetable,
    _any('''
(?:green|snap|string|yellow|wax) beans?|green peas?|peas and carrot|snowpea|
sugar snap|balsam-pear|bitter gourd|thoran|avial|sabzi|sabji|gobi|bhindi|
baingan|bharta|poriyal|vegetable|salad|potato|potatoe|tomato|tomatoe'''),
  ),
  (
    FoodKind.curry,
    _any('''
dal|daal|dhal|sambar|sambhar|rasam|curry|kurma|korma|masala|makhani|kadhi|
rajma|chole|chana|kadala|parippu|bhaji|paneer (?=[a-z])|(?:matar|palak|kadai|
shahi) paneer|chutney|bean|lentil|chickpea|pea|cowpea|pigeonpea|soybean|tofu|
tempeh|hummus|falafel|edamame|lupin|mothbean|broadbean|lima|natto|miso|
hyacinth-bean|soy|refried|succotash|pulse|legume|sauce|salsa|dip|
winged bean|mungo'''),
  ),
  (
    FoodKind.fruit,
    _any('''
apple|applesauce|banana|mango|mangoe|orange|grape|pineapple|papaya|guava|
pomegranate|watermelon|melon|cantaloupe|pear|peach|peache|plum|apricot|cherry|
cherrie|berry|berrie|[a-z]+berry|[a-z]+berrie|fig|date|raisin|prune|currant|
kiwifruit|kiwi|lychee|litchi|longan|jackfruit|breadfruit|soursop|sapodilla|
chikoo|tangerine|clementine|mandarin|grapefruit|lemon|lime|fruit|persimmon|
nectarine|passion-fruit|rambutan|loquat|sapote|rhubarb|avocado|coconut|tamarind|jujube|quince|
starfruit|carambola|plantain|durian|kumquat|amla'''),
  ),
  (
    FoodKind.vegetable,
    _any('''
broccoli|cabbage|cauliflower|carrot|spinach|onion|garlic|ginger|pepper|chilli|
okra|eggplant|brinjal|cucumber|pumpkin|squash|zucchini|gourd|beet|radish|
radishe|turnip|parsnip|rutabaga|celery|celeriac|lettuce|kale|chard|collard|
green|leek|shallot|chive|asparagus|artichoke|brussels sprout|sprout|mushroom|
corn|yam|taro|cassava|tapioca|seaweed|kelp|bamboo shoot|lotus root|fennel|
arugula|endive|escarole|radicchio|watercress|cress|kohlrabi|chayote|jicama|
yambean|okara|olive|pickle|sauerkraut|coleslaw|parsley|coriander|cilantro|
mint|basil|leave|leaf|drumstick|moringa|amaranth|purslane|palak|aloo|
burdock|salsify|cactus|nopale|water convolvulus|lambsquarter|cardoon|jute|
chicory|borage|dock|arrowhead|horseradish|ketchup|catsup|flower|fern|shoot|
butterbur|waxgourd|arrowroot|kimchi'''),
  ),
  (
    FoodKind.dairy,
    _any('''
milk|soymilk|cheese|yogurt|yoghurt|curd|dahi|raita|paneer|cream|creamer|whey|
kefir|cottage|khoa|mozzarella|cheddar'''),
  ),
  (
    FoodKind.fat,
    _any('''
butter|margarine|margarine-like|shortening|lard|oil|fat|mayonnaise|dressing|
ghee|vanaspati|tallow|drippings'''),
  ),
  // Names from the UK list that nothing above knows.
  (
    FoodKind.vegetable,
    _any('''
aubergine|courgette|swede|marrow|cho cho|kohl rabi|rocket|raddiccio|gherkin|
pak choi|beansprout|beetroot|sweetcorn|tannia|laverbread|callaloo|mchicha|
piccalilli|ratatouille|tinda|tori|lotus tuber|saag|bele|chervil|dill|sage(?! valley)|
thyme|rosemary|tarragon|marjoram|mixed herb|tabouleh'''),
  ),
  (
    FoodKind.fish,
    _any('''
coley|dab|hake|hoki|plaice|turbot|skate|whiting|sprat|kipper|bloater|monkfish|
mullet|pangasius|ling|bream|scampi|cuttlefish|cockle|whelk|winkle|langoustine|
caviare|taramasalata|shark|john dory|katla|boal|ayr|bacha|chital|kalabasu|
khatiyu|bouillabaisse|kedgeree'''),
  ),
  (
    FoodKind.fruit,
    _any('''
[a-z]+currant|damson|greengage|sultana|medlar|pomelo|ortanique|feijoa|babaco|
mangosteen|ackee|peel|matoki'''),
  ),
  (
    FoodKind.sweet,
    _any('''
trifle|toffee|sweet|treacle|icing|meringue|macaroon|marzipan|nougat|flapjack|
gingerbread|shortbread|tiramisu|liquorice allsort|malteser|mars bar|milky way|
bounty bar|topic|smartie-type|peppermint|truffle|blancmange|knickerbocker glory|
jellabi|gajjeralla|pinni|sevyian|jamen|mincemeat|glucose liquid|gelatine'''),
  ),
  (
    FoodKind.meat,
    _any('''
haggis|kidney|heart|tripe|oxtail|brawn|saveloy|suet|goulash|toad in the hole|
hotpot|coq au vin|moussaka|pastichio'''),
  ),
  (
    FoodKind.drink,
    _any(
      'lager|shandy|stout|sherry|port|vermouth|spirit|lucozade|ovaltine|complan',
    ),
  ),
  (FoodKind.bread, _any('crumpet|bannock|oatcake|minibread|welsh rarebit')),
  (FoodKind.curry, _any('dahl|gram|khadhi|houmous|guacamole|pesto|tzatziki')),
  (
    FoodKind.snack,
    _any('papadum|bombay mix|twiglet|chevda|pasty|quiche|pot savourie'),
  ),
  (FoodKind.grain, _any('risotto|lasagne|sago|wheatgerm|coo-coo')),
  (FoodKind.nut, _any('tigernut')),
  (FoodKind.fat, _any('butteroil')),
  (FoodKind.fastFood, _any('vegeburger')),
];
