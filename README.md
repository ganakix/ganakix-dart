# ganakix (Dart / Flutter)

A thin client for the Ganakix astrology API: one method per route, no
dependencies. It uses `dart:io`; on the web, pass your own `transport`.

> Preview release, version 0.1.2.

Get a free API key at https://ganakix.com. API reference: https://ganakix.com/docs/reference

## Install

From pub.dev ([ganakix](https://pub.dev/packages/ganakix)):

```sh
dart pub add ganakix
# Flutter: flutter pub add ganakix
```

Or from GitHub:

```sh
dart pub add ganakix --git-url https://github.com/ganakix/ganakix-dart
# Flutter: flutter pub add ganakix --git-url https://github.com/ganakix/ganakix-dart
```

## Quickstart

```dart
import 'dart:io';

import 'package:ganakix/ganakix.dart';

Future<void> main() async {
  final ganakix = GanakixClient(apiKey: Platform.environment['GANAKIX_API_KEY']!);
  try {
    final reply = await ganakix.panchanga({
      'datetime_utc': '2024-06-15T04:00:00Z',
      'latitude': 51.5074,
      'longitude': -0.1278,
      'timezone': 'Europe/London',
    });
    print(reply['data']);
  } on GanakixError catch (e) {
    print('${e.status} ${e.code} ${e.requestId}');
  }
}
```

Keep your key on your server: an app that ships the key gives it to anyone who
unpacks the app. Call the API from your backend and pass the reply on.

POST routes take the request body as a map; GET routes take their path and
query parameters as arguments. Every method also takes `requestId:`. It returns
the API's reply as sent: `success`, `version`, `request_id`, `timestamp` and
`data`. Any reply outside 2xx throws `GanakixError` with `status`, `code`,
`requestId` and `body`.

The same call as a program you can run: [example/example.dart](example/example.dart).

## Live smoke test

One live `/birth-chart` call with a made-up chart, to check a key and a server. It needs `GANAKIX_API_KEY`; `GANAKIX_BASE_URL` is optional (the default is `https://api.ganakix.com/v1`). It prints the request id and exits 0 on success, 1 on an error reply, 2 without a key. It never prints the key.

```sh
GANAKIX_API_KEY=... dart run example/smoke.dart
```

## Develop

```sh
dart pub get --offline
dart analyze
dart run test/client_test.dart
```
