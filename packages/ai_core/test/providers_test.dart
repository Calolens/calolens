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
        adapter: h,
      ).decide('state', const [fat]);
      expect(r.value.single.calibrated, isFalse);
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

    test('sends a two letter language for speech', () async {
      final h = FakeHttp([
        (200, {'text': 'two idlis'}),
      ]);
      await OpenAiCompatibleProvider.openAi(apiKey: key, adapter: h)
          .transcriber!
          .transcribe(AudioInput(Uint8List(4), languageCode: 'ml-IN'));
      expect(h.bodies[0], contains('\r\n\r\nml\r\n'));
    });
  });

  group('Anthropic', () {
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
