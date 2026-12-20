// The client against a mock transport: no network, no key.
// `dart run test/client_test.dart` (no test package needed).
import 'dart:convert';

import 'package:ganakix/ganakix.dart';

const key = 'test-key-not-real';

class Seen {
  final String method;
  final Uri url;
  final Map<String, String> headers;
  final String? body;
  Seen(this.method, this.url, this.headers, this.body);
}

Transport mock(int status, Object reply, List<Seen> seen) =>
    (method, url, headers, body) async {
      seen.add(Seen(method, url, headers, body));
      return TransportReply(
          status, {'x-request-id': 'req-1'}, jsonEncode(reply));
    };

var failures = 0;
void check(bool ok, String what) {
  if (!ok) {
    failures++;
    print('FAIL: $what');
  }
}

Future<void> main() async {
  // Posts JSON with the key and returns the envelope.
  var seen = <Seen>[];
  final envelope = {
    'success': true,
    'version': '1',
    'request_id': 'r',
    'timestamp': 't',
    'data': {'tithi': 'made-up'}
  };
  var c = GanakixClient(
      apiKey: key,
      baseUrl: 'https://mock.invalid/v1/',
      transport: mock(200, envelope, seen));
  final reply = await c
      .panchanga({'datetime_utc': '2000-01-01T00:00:00Z'}, requestId: 'abc');
  check(jsonEncode(reply) == jsonEncode(envelope), 'envelope returned');
  check(seen[0].url.toString() == 'https://mock.invalid/v1/panchanga',
      'url ${seen[0].url}');
  check(seen[0].method == 'POST', 'method');
  check(seen[0].headers['authorization'] == 'Bearer $key', 'auth header');
  check(seen[0].headers['x-request-id'] == 'abc', 'request id');
  check(seen[0].body == jsonEncode({'datetime_utc': '2000-01-01T00:00:00Z'}),
      'body');

  // Fills path parameters and leaves out unset query values.
  seen = <Seen>[];
  c = GanakixClient(
      apiKey: key,
      baseUrl: 'https://mock.invalid/v1',
      transport: mock(200, {'success': true}, seen));
  await c.tarotCardsCardId('major 00/fool');
  await c.locationSearch('made-up town', limit: 3);
  check(
      seen[0].url.toString() ==
          'https://mock.invalid/v1/tarot/cards/major%2000%2Ffool',
      'path ${seen[0].url}');
  check(seen[0].body == null, 'no body on GET');
  check(
      seen[1].url.toString() ==
          'https://mock.invalid/v1/location/search?q=made-up%20town&limit=3',
      'query ${seen[1].url}');

  // Raises GanakixError with the API's code and the request id.
  seen = <Seen>[];
  c = GanakixClient(
      apiKey: key,
      transport: mock(
          422,
          {
            'error': {'code': 'INVALID_DATE', 'message': 'bad date'}
          },
          seen));
  try {
    await c.birthChart({});
    check(false, 'should throw');
  } on GanakixError catch (e) {
    check(e.status == 422 && e.code == 'INVALID_DATE' && e.requestId == 'req-1',
        'error fields');
    check(!e.toString().contains(key) && !c.toString().contains(key),
        'key never shown');
  }
  check(
      seen[0]
          .url
          .toString()
          .startsWith('https://api.ganakix.com/v1/birth-chart'),
      'default base url');

  // Needs a key.
  try {
    GanakixClient(apiKey: '');
    check(false, 'empty key accepted');
  } on ArgumentError {
    // expected
  }

  print(failures == 0
      ? 'client_test: all checks passed'
      : 'client_test: $failures failed');
  if (failures != 0) throw StateError('$failures checks failed');
}
