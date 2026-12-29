import 'dart:convert';
import 'dart:typed_data';

import 'package:ai_core/ai_core.dart';
import 'package:dio/dio.dart';
import 'package:test/test.dart';

import 'fake_http.dart';

const key = 'sk_test_0123456789abcdef0123456789';
const items =
    '{"is_food":true,"items":[{"name":"idli","portion_value":2,'
    '"portion_unit":"piece"}],"notes":null}';
const printed =
    '{"seen":"Per 100 g","readable":true,"basis":"per_100g","kcal":539,'
    '"protein_g":6.8,"carbs_g":53.7,"fat_g":33}';
const fat = ChoiceQuestion('fat', 'How much?', {'none': 'No', 'lots': 'Yes'});
final photo = ImageInput(Uint8List.fromList([255, 216, 1, 2]));

(int, Object) chatReply(String text) => (
  200,
  {
    'choices': [
      {
        'message': {'content': text},
        'finish_reason': 'stop',
      },
    ],
    'usage': {'prompt_tokens': 10, 'completion_tokens': 5},
  },
);

(int, Object) claudeReply(String text, {String stop = 'end_turn'}) => (
  200,
  {
    'model': 'claude-opus-5-6',
    'stop_reason': stop,
    'content': [
      {'type': 'thinking', 'thinking': ''},
      {'type': 'text', 'text': text},
    ],
    'usage': {'input_tokens': 7, 'output_tokens': 3},
  },
);

Matcher fails(AiErrorKind kind) =>
    throwsA(isA<AiException>().having((e) => e.kind, 'kind', kind));

void main() {
  group('Sarvam', () {
    test('names food in a photo with an inline image', () async {
      final h = FakeHttp([chatReply(items)]);
      final r = await SarvamProvider(apiKey: key, adapter: h).fromPhoto(
        photo,
        const AnalysisContext(mealSlot: 'breakfast', note: 'with ghee'),
      );
      expect(r.value.items.single.name, 'idli');
      expect(r.usage.inputTokens, 10);
      expect(
        h.requests.single.uri.toString(),
        'https://api.sarvam.ai/v2/chat/completions',
      );
      expect(h.requests.single.headers['api-subscription-key'], key);
      expect(h.json(0)['model'], 'gemma4');
      expect(h.bodies[0], contains('data:image/jpeg;base64,/9gBAg=='));
      expect(h.bodies[0], contains('with ghee'));
      expect(h.bodies[0], isNot(contains(key)));
    });

    test('copies a nutrition table from a photo', () async {
      final h = FakeHttp([chatReply(printed)]);
      final r = await SarvamProvider(apiKey: key, adapter: h).copyLabel(photo);
      expect(r.value.kcal, 539);
      expect(r.value.protein, 6.8);
      expect(h.bodies.single, contains(photo.base64));
      expect(h.bodies.single, contains('per_serving'));
    });

    test('asks once more after an unusable reply', () async {
      final h = FakeHttp([chatReply('Sorry!'), chatReply(items)]);
      final r = await SarvamProvider(
        apiKey: key,
        adapter: h,
      ).fromText('2 idli', const AnalysisContext());
      expect(r.value.items, hasLength(1));
      expect(r.usage.inputTokens, 20);
      expect(h.json(0)['model'], 'gemma4');
    });

    test('gives up after two unusable replies', () async {
      final h = FakeHttp([chatReply('no'), chatReply('no')]);
      final p = SarvamProvider(apiKey: key, adapter: h);
      await expectLater(
        p.fromText('x', const AnalysisContext()),
        fails(AiErrorKind.badResponse),
      );
    });

    test('drops response_format when the server rejects it', () async {
      final h = FakeHttp([
        (400, {'error': 'response_format not supported'}),
        chatReply(items),
        chatReply(items),
      ]);
      final p = SarvamProvider(apiKey: key, adapter: h);
      await p.fromPhoto(photo, const AnalysisContext());
      expect(h.json(0).containsKey('response_format'), isTrue);
      expect(h.json(1).containsKey('response_format'), isFalse);
      await p.fromPhoto(photo, const AnalysisContext());
      expect(h.json(2).containsKey('response_format'), isFalse);
    });

    test('decides with Prism for text and Clef for photos', () async {
      final reply = {
        'answers': {
          'fat': {
            'choice': 'lots',
            'confidence': 0.7,
            'probabilities': {'none': 0.3, 'lots': 0.7},
          },
          'sweet': {'noul': 0.9},
          'size': {
            'score': 1,
            'probabilities': {'0': 0.1, '1': 0.9},
          },
        },
      };
      final h = FakeHttp([(200, reply), (200, reply)]);
      final p = SarvamProvider(apiKey: key, adapter: h);
      const qs = [
        fat,
        YesNoQuestion('sweet', 'Sugar?'),
        ScoreQuestion('size', 'Size?', ['small', 'large']),
      ];
      final r = await p.decide('state', qs);
      expect(r.value.map((d) => d.top), ['lots', 'yes', '1']);
      expect(r.value.every((d) => d.calibrated), isTrue);
      final sent = h.json(0);
      expect(sent['model'], 'sarvam-prism');
      expect(sent.containsKey('images'), isFalse);
      expect((sent['questions']! as Map)['fat'], {
        'type': 'choice',
        'instructions': 'How much?',
        'criteria': {'none': 'No', 'lots': 'Yes'},
      });
      expect((sent['questions']! as Map)['sweet'], {
        'type': 'noul',
        'instructions': 'Sugar?',
      });
      await p.decide('state', qs, image: photo);
      expect(h.json(1)['model'], 'clef');
      // Sarvam refuses bare base64.
      expect(
        (h.json(1)['images']! as List).single,
        startsWith('data:image/jpeg;base64,'),
      );
    });

    test('a chat model that is picked for decisions answers in JSON', () async {
      final h = FakeHttp([
        (
          200,
          {
            'choices': [
              {
                'message': {
                  'content': jsonEncode({
                    'fat': {'none': 0.2, 'lots': 0.8},
                  }),
                },
                'finish_reason': 'stop',
              },
            ],
          },
        ),
      ]);
      final r = await SarvamProvider(
        apiKey: key,
        models: const {AiJob.photoDecision: 'gemma4'},
        adapter: h,
      ).decide('state', const [fat], image: photo);
      expect(h.requests.single.path, endsWith('v2/chat/completions'));
      expect(h.json(0)['model'], 'gemma4');
      expect(r.value.single.top, 'lots');
      expect(r.value.single.calibrated, isFalse);
    });

    test('transcribes with food terms and returns speech audio', () async {
      final h = FakeHttp([
        (200, {'transcript': ' രണ്ട് ഇഡ്ഡലി ', 'language_code': 'ml-IN'}),
        (
          200,
          {
            'audios': [
              base64Encode([1, 2, 3]),
            ],
          },
        ),
      ]);
      final p = SarvamProvider(apiKey: key, adapter: h);
      final t = await p.transcriber.transcribe(
        AudioInput(
          Uint8List.fromList(utf8.encode('RIFF')),
          keyterms: List.generate(80, (i) => 'dish$i'),
        ),
      );
      expect(t.value, 'രണ്ട് ഇഡ്ഡലി');
      expect(h.requests[0].path, 'speech-to-text');
      expect(h.bodies[0], contains('saaras:v4'));
      expect(h.bodies[0], contains('unknown'));
      expect(h.bodies[0], contains('dish49'));
      expect(h.bodies[0], isNot(contains('dish50')));
      final s = await p.speaker.speak('hello', 'en-IN');
      expect(s.value, [1, 2, 3]);
      expect(h.json(1)['model'], 'bulbul:v4-flash');
    });
  });

  group('OpenAI', () {
    test('uses its own token field and marks decisions as weaker', () async {
      final h = FakeHttp([chatReply('{"fat":{"none":0.1,"lots":0.9}}')]);
      final r = await OpenAiCompatibleProvider.openAi(
        apiKey: key,
        models: const {AiJob.textDecision: 'gpt-6.2-sol'},
        adapter: h,
      ).decide('state', const [fat]);
      expect(r.value.single.calibrated, isFalse);
      expect(h.json(0)['reasoning_effort'], 'low');
      expect(h.json(0).containsKey('max_completion_tokens'), isTrue);
      expect(h.json(0).containsKey('max_tokens'), isFalse);
      expect(h.requests.single.headers['Authorization'], 'Bearer $key');
    });

    test('reports a refusal', () {
      final h = FakeHttp([
        (
          200,
          {
            'choices': [
              {
                'message': {'content': null, 'refusal': 'No'},
              },
            ],
          },
        ),
      ]);
      expect(
        OpenAiCompatibleProvider.openAi(
          apiKey: key,
          adapter: h,
        ).summarise('f', 'English'),
        fails(AiErrorKind.refused),
      );
    });

    test('decides with its Decisions API', () async {
      final h = FakeHttp([
        (
          200,
          {
            'answers': [
              {
                'type': 'choice',
                'name': 'fat',
                'choice': 'lots',
                'probabilities': [
                  {'value': 'none', 'probability': 0.2},
                  {'value': 'lots', 'probability': 0.8},
                ],
              },
              {'type': 'predicate', 'name': 'sweet', 'probability': 0.1},
              {
                'type': 'score',
                'name': 'size',
                'score': 0.9,
                'probabilities': [
                  {'value': 0, 'label': 'small', 'probability': 0.1},
                  {'value': 1, 'label': 'large', 'probability': 0.9},
                ],
              },
            ],
            'usage': {'input_tokens': 12},
          },
        ),
      ]);
      final r = await OpenAiCompatibleProvider.openAi(apiKey: key, adapter: h)
          .decide('state', const [
            fat,
            YesNoQuestion('sweet', 'Sugar?'),
            ScoreQuestion('size', 'Size?', ['small', 'large']),
          ], image: photo);
      expect(r.value.map((d) => d.top), ['lots', 'no', '1']);
      expect(r.value.every((d) => d.calibrated), isTrue);
      expect(r.usage.inputTokens, 12);
      expect(h.requests.single.path, 'decisions');
      final questions = h.json(0)['questions']! as List;
      expect(questions[0], {
        'name': 'fat',
        'instructions': 'How much?',
        'type': 'choice',
        'choices': [
          {'value': 'none', 'description': 'No'},
          {'value': 'lots', 'description': 'Yes'},
        ],
      });
      expect((questions[1] as Map)['type'], 'predicate');
    });

    test('lists general models that are not about to close', () async {
      final h = FakeHttp([
        (
          200,
          {
            'data': [
              {'id': 'gpt-6-luna'},
              {'id': 'gpt-6.3-astra'},
              {'id': 'gpt-5.1', 'shutdown_date': 1806537600},
              {'id': 'gpt-6.2-astra-2026-10-01'},
              {'id': 'gpt-image-2'},
              {'id': 'gpt-5.3-codex'},
              {'id': 'gpt-transcribe'},
              {'id': 'text-embedding-3-small'},
            ],
          },
        ),
      ]);
      final all = await OpenAiCompatibleProvider.openAi(
        apiKey: key,
        adapter: h,
      ).listModels();
      expect(all.map((m) => m.id), [
        'gpt-6-luna',
        'gpt-6.3-astra',
        'gpt-transcribe',
      ]);
      expect(all.last.jobs, {AiJob.speech});
    });

    test('sends languages and food names for speech', () async {
      final h = FakeHttp([
        (200, {'text': 'two idlis'}),
      ]);
      await OpenAiCompatibleProvider.openAi(
        apiKey: key,
        adapter: h,
      ).transcriber!.transcribe(
        AudioInput(
          Uint8List(4),
          languageCode: 'od-IN',
          keyterms: const ['idli', '<b>', 'dosa'],
        ),
      );
      expect(h.bodies[0], contains('name="languages[]"\r\n\r\nor\r\n'));
      expect(h.bodies[0], isNot(contains('name="language"')));
      expect(h.bodies[0], contains('name="keywords[]"\r\n\r\nidli\r\n'));
      expect(h.bodies[0], contains('name="keywords[]"\r\n\r\ndosa\r\n'));
      expect(h.bodies[0], isNot(contains('<b>')));
    });

    test('tries without the language when it is refused', () async {
      final h = FakeHttp([
        (
          400,
          {
            'error': {'message': 'Unsupported language'},
          },
        ),
        (200, {'text': 'two idlis'}),
      ]);
      final r = await OpenAiCompatibleProvider.openAi(apiKey: key, adapter: h)
          .transcriber!
          .transcribe(AudioInput(Uint8List(4), languageCode: 'ml-IN'));
      expect(r.value, 'two idlis');
      expect(h.bodies[1], isNot(contains('languages')));
    });

    test('sends one two letter language to another server', () async {
      final h = FakeHttp([
        (200, {'text': 'two idlis'}),
      ]);
      await OpenAiCompatibleProvider(
        id: 'custom',
        baseUrl: 'https://example.com/v1',
        apiKey: null,
        models: const {AiJob.speech: 'whisper'},
        adapter: h,
      ).transcriber!.transcribe(
        AudioInput(Uint8List(4), languageCode: 'ml-IN'),
      );
      expect(h.bodies[0], contains('name="language"\r\n\r\nml\r\n'));
    });
  });

  group('Google', () {
    (int, Object) reply(List<Object> content, {String status = 'completed'}) =>
        (
          200,
          {
            'status': status,
            'steps': [
              {'type': 'thought', 'signature': 'x'},
              {'type': 'model_output', 'content': content},
            ],
            'usage': {
              'total_input_tokens': 9,
              'total_output_tokens': 4,
              'total_thought_tokens': 3,
            },
          },
        );
    Map<String, Object?> text(String t) => {'type': 'text', 'text': t};

    test('names food and asks Google not to keep the photo', () async {
      final h = FakeHttp([
        reply([text(items)]),
      ]);
      final r = await GoogleProvider(
        apiKey: key,
        adapter: h,
      ).fromPhoto(photo, const AnalysisContext());
      expect(r.value.items.single.name, 'idli');
      expect(r.usage.inputTokens, 9);
      expect(r.usage.outputTokens, 7);
      final sent = h.json(0);
      expect(h.requests.single.path, 'interactions');
      expect(h.requests.single.headers['x-goog-api-key'], key);
      expect(sent['store'], isFalse);
      expect(sent['model'], 'gemini-helium');
      expect((sent['response_format']! as Map)['schema'], mealItemsSchema);
      expect((sent['input']! as List).first, {
        'type': 'image',
        'data': photo.base64,
        'mime_type': 'image/jpeg',
      });
    });

    test('copies a nutrition table from a photo', () async {
      final h = FakeHttp([
        reply([text(printed)]),
      ]);
      final r = await GoogleProvider(apiKey: key, adapter: h).copyLabel(photo);
      expect(r.value.fat, 33);
      expect(h.json(0)['store'], isFalse);
      expect(h.bodies.single, contains(photo.base64));
    });

    test('decides with the decision model or in JSON', () async {
      final h = FakeHttp([
        (
          200,
          {
            'answers': {
              'fat': {
                'type': 'choice',
                'choice': 'lots',
                'probabilities': {'none': 0.1, 'lots': 0.9},
              },
            },
          },
        ),
        reply([text('{"fat":{"none":0.1,"lots":0.9}}')]),
      ]);
      final a = await GoogleProvider(
        apiKey: key,
        adapter: h,
      ).decide('state', const [fat], image: photo);
      expect(a.value.single.calibrated, isTrue);
      expect(h.requests[0].path, 'decisions');
      expect(h.json(0)['model'], 'gemini-decision-2');
      final b = await GoogleProvider(
        apiKey: key,
        models: const {AiJob.textDecision: 'gemini-helium'},
        adapter: h,
      ).decide('state', const [fat]);
      expect(b.value.single.calibrated, isFalse);
      expect(h.requests[1].path, 'interactions');
    });

    test('hears and reads aloud', () async {
      final h = FakeHttp([
        reply([text(' two idlis ')]),
        reply([
          {
            'type': 'audio',
            'data': base64Encode([1, 2, 3]),
          },
        ]),
        reply([text(' ')]),
      ]);
      final p = GoogleProvider(apiKey: key, adapter: h);
      final audio = AudioInput(
        Uint8List(4),
        languageCode: 'od-IN',
        keyterms: const ['idli'],
      );
      expect((await p.transcriber!.transcribe(audio)).value, 'two idlis');
      expect(h.json(0)['generation_config'], {
        'transcription_config': {
          'language_codes': ['or-IN'],
          'custom_vocabulary': ['idli'],
        },
      });
      expect((await p.speaker!.speak('hello', 'en-IN')).value, [1, 2, 3]);
      expect(h.json(1)['model'], 'gemini-3.8-flash-tts');
      expect(p.transcriber!.transcribe(audio), fails(AiErrorKind.noSpeech));
    });

    test('tells a stopped answer from one that was cut off', () async {
      Future<Object?> ask(List<Object> replies) => GoogleProvider(
        apiKey: key,
        adapter: FakeHttp(replies),
      ).transcriber!.transcribe(AudioInput(Uint8List(4)));
      await expectLater(
        ask([reply([], status: 'incomplete')]),
        fails(AiErrorKind.badResponse),
      );
      await expectLater(
        ask([
          (
            200,
            {
              'status': 'failed',
              'error': {'code': 'safety', 'message': 'Blocked'},
            },
          ),
        ]),
        fails(AiErrorKind.refused),
      );
      await expectLater(
        ask([
          (
            400,
            {
              'error': {'code': 'prohibited_content', 'message': 'Blocked'},
            },
          ),
        ]),
        fails(AiErrorKind.refused),
      );
    });

    test('lists the models that fit a job', () async {
      Map<String, Object?> m(String id, [String way = 'generateContent']) => {
        'name': 'models/$id',
        'displayName': id.toUpperCase(),
        'supportedGenerationMethods': [way],
      };
      final h = FakeHttp([
        (
          200,
          {
            'models': [
              m('gemini-helium'),
              m('gemini-3.8-flash'),
              m('gemini-3.8-flash-tts'),
              m('gemini-transcribe-1'),
              m('gemini-transcribe-live-1'),
              m('gemini-decision-2', 'decide'),
              m('gemini-3.1-flash-lite-image'),
              m('gemini-embedding-2', 'embedContent'),
              m('gemma-4'),
            ],
          },
        ),
      ]);
      final all = await GoogleProvider(apiKey: key, adapter: h).listModels();
      expect(
        {for (final x in all) x.id: x.jobs},
        {
          'gemini-helium': imageJobs,
          'gemini-3.8-flash': imageJobs,
          'gemini-3.8-flash-tts': {AiJob.voice},
          'gemini-transcribe-1': {AiJob.speech},
          'gemini-decision-2': decisionJobs,
        },
      );
    });
  });

  group('model lists', () {
    test('every suggested model is known and can do its job', () {
      for (final (models, known) in [
        (SarvamProvider.defaultModels, SarvamProvider.knownModels),
        (GoogleProvider.defaultModels, GoogleProvider.knownModels),
        (
          OpenAiCompatibleProvider.openAiModels,
          OpenAiCompatibleProvider.knownOpenAiModels,
        ),
        (AnthropicProvider.defaultModels, AnthropicProvider.knownModels),
      ]) {
        for (final e in models.entries) {
          final m = known.singleWhere((m) => m.id == e.value);
          expect(m.jobs, contains(e.key), reason: e.value);
          expect(m.price, isNotNull);
        }
      }
    });

    test('today\'s list decides what is still offered', () async {
      Map<String, Object?> m(
        String id, {
        String way = '/v2/chat/completions',
        bool sees = false,
        String status = 'ga',
      }) => {
        'id': id,
        'display_name': id.toUpperCase(),
        'status': status,
        'endpoints': [way],
        'supports_image_input': sees,
        'pricing': {'currency': 'INR', 'input': 40, 'output': 100},
      };
      final h = FakeHttp([
        (
          200,
          {
            'data': [
              m('gemma4', sees: true),
              m('qwen', sees: true),
              m('beta', sees: true, status: 'beta'),
              m('sarvam-105b'),
              m('clef', way: '/v2/systemone'),
              m('embed', way: '/v2/embeddings'),
            ],
          },
        ),
      ]);
      final live = await SarvamProvider(apiKey: key, adapter: h).listModels();
      const known = SarvamProvider.knownModels;
      final sees = modelsFor(AiJob.photo, known, live);
      expect(sees.known.map((m) => m.id), ['gemma4']);
      expect(sees.known.single.price!.input, 40);
      expect(sees.known.single.name, 'Gemma 4 31B');
      expect(sees.more.map((m) => m.id), ['qwen']);
      // The list leaves speech out, so it says nothing about it.
      expect(modelsFor(AiJob.speech, known, live).known, hasLength(1));
      expect(
        modelsFor(AiJob.photoDecision, known, live).known.map((m) => m.id),
        ['gemma4', 'clef'],
      );
      // Without a list, everything the app knows is offered.
      expect(modelsFor(AiJob.photo, known, null).known, hasLength(2));
    });

    test('Sarvam 105B is asked for JSON in words only', () async {
      final h = FakeHttp([chatReply(items), chatReply(items)]);
      for (final model in ['sarvam-105b', 'sarvam-105b-conversations']) {
        await SarvamProvider(
          apiKey: key,
          models: {AiJob.text: model},
          adapter: h,
        ).fromText('idli', const AnalysisContext());
      }
      expect(h.json(0).containsKey('response_format'), isFalse);
      expect(h.json(1).containsKey('response_format'), isTrue);
    });
  });

  group('Anthropic', () {
    test('lists models that can answer with a schema', () async {
      Map<String, Object?> m(String id, {bool sees = true, bool can = true}) =>
          {
            'id': id,
            'display_name': id,
            'capabilities': {
              'effort': {'supported': can},
              'structured_outputs': {'supported': can},
              'image_input': {'supported': sees},
            },
          };
      final h = FakeHttp([
        (
          200,
          {
            'data': [m('a'), m('b', sees: false), m('c', can: false)],
          },
        ),
      ]);
      final all = await AnthropicProvider(apiKey: key, adapter: h).listModels();
      expect(
        {for (final x in all) x.id: x.jobs},
        {'a': imageJobs, 'b': textJobs},
      );
    });

    test('Haiku is asked without a fallback', () async {
      final h = FakeHttp([claudeReply(items)]);
      await AnthropicProvider(
        apiKey: key,
        models: const {AiJob.text: 'claude-haiku-5-5'},
        adapter: h,
      ).fromText('idli', const AnalysisContext());
      expect(h.json(0).containsKey('fallbacks'), isFalse);
    });

    test('sends image, schema and fallbacks, and skips thinking', () async {
      final h = FakeHttp([claudeReply(items)]);
      final r = await AnthropicProvider(
        apiKey: key,
        adapter: h,
      ).fromPhoto(photo, const AnalysisContext());
      expect(r.value.items.single.name, 'idli');
      expect(r.usage.outputTokens, 3);
      final b = h.json(0);
      expect(b['fallbacks'], 'default');
      expect(b.containsKey('temperature'), isFalse);
      expect((b['output_config']! as Map)['format'], isNotNull);
      expect(h.requests.single.headers['x-api-key'], key);
      expect(h.requests.single.headers['anthropic-version'], '2026-10-21');
    });

    test('copies a nutrition table from a photo', () async {
      final h = FakeHttp([claudeReply(printed)]);
      final r = await AnthropicProvider(
        apiKey: key,
        adapter: h,
      ).copyLabel(photo);
      expect(r.value.kcal, 539);
      expect(r.value.protein, 6.8);
      expect(h.bodies.single, contains(photo.base64));
      expect(h.bodies.single, contains('per_serving'));
    });

    test('checks the stop reason before reading content', () async {
      final p = AnthropicProvider(
        apiKey: key,
        adapter: FakeHttp([
          claudeReply(items, stop: 'refusal'),
          claudeReply(items, stop: 'schema_enforcement_failed'),
        ]),
      );
      const ctx = AnalysisContext();
      await expectLater(p.fromText('x', ctx), fails(AiErrorKind.refused));
      await expectLater(p.fromText('x', ctx), fails(AiErrorKind.badResponse));
    });
  });

  group('errors', () {
    final cases = {
      401: AiErrorKind.auth,
      402: AiErrorKind.payment,
      403: AiErrorKind.auth,
      404: AiErrorKind.modelNotFound,
      413: AiErrorKind.tooLarge,
      429: AiErrorKind.rateLimited,
      500: AiErrorKind.server,
      503: AiErrorKind.server,
      504: AiErrorKind.timeout,
      529: AiErrorKind.server,
    };
    test('the words of a reply can say more than its status', () {
      AiException read(int status, Object? data) {
        final o = RequestOptions(path: '/');
        return AiException.from(
          DioException(
            requestOptions: o,
            response: Response(
              requestOptions: o,
              statusCode: status,
              data: data,
            ),
          ),
        );
      }

      expect(
        read(400, {
          'error': {
            'code': 400,
            'message': 'API key not valid. Please pass a valid API key.',
            'status': 'INVALID_ARGUMENT',
          },
        }).kind,
        AiErrorKind.auth,
      );
      expect(
        read(429, {
          'error': {'message': 'Quota', 'code': 'insufficient_quota'},
        }).kind,
        AiErrorKind.payment,
      );
      expect(
        read(400, {
          'error': {
            'type': 'invalid_request_error',
            'message': 'Your credit balance is too low to access the API.',
          },
        }).kind,
        AiErrorKind.payment,
      );
      final down = read(502, '<html><h1>502 Bad Gateway</h1></html>');
      expect(down.kind, AiErrorKind.server);
      expect(down.detail, isNull);
    });

    test('tokens can be counted as 12.0', () {
      expect([tokenCount(12.0), tokenCount(3), tokenCount('x')], [12, 3, null]);
    });

    cases.forEach((status, kind) {
      test('$status is ${kind.name}', () {
        final h = FakeHttp([
          (
            status,
            {
              'error': {'message': 'bad key $key'},
            },
          ),
        ]);
        expect(
          SarvamProvider(apiKey: key, adapter: h).checkKey(),
          throwsA(
            isA<AiException>()
                .having((e) => e.kind, 'kind', kind)
                .having((e) => '$e', 'text', isNot(contains(key))),
          ),
        );
      });
    });

    test('a lost connection is a network error', () {
      final h = FakeHttp([
        DioException.connectionError(
          requestOptions: RequestOptions(),
          reason: 'offline',
        ),
      ]);
      expect(
        SarvamProvider(apiKey: key, adapter: h).checkKey(),
        fails(AiErrorKind.network),
      );
    });

    test('a page that is not JSON is a bad response', () {
      final h = FakeHttp([(200, '<html>hotel wifi</html>')]);
      expect(
        SarvamProvider(apiKey: key, adapter: h).checkKey(),
        fails(AiErrorKind.badResponse),
      );
    });

    test('custom addresses must use https', () {
      for (final url in ['http://10.0.0.2:8000/v1', 'ftp://x', 'nonsense']) {
        expect(
          () => OpenAiCompatibleProvider(
            id: 'custom',
            baseUrl: url,
            apiKey: null,
            models: const {},
          ),
          throwsArgumentError,
        );
      }
    });
  });
}
