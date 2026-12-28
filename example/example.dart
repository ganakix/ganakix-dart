// The panchang of one day at one place, and what to do when a call fails.
//
//   GANAKIX_API_KEY=... dart run example/example.dart
//
// Keep the key on your own server: never put it in an app or a web page.
import 'dart:io';

import 'package:ganakix/ganakix.dart';

Future<void> main() async {
  final key = Platform.environment['GANAKIX_API_KEY'] ?? '';
  if (key.isEmpty) {
    stderr.writeln('Set GANAKIX_API_KEY. Get a key at https://ganakix.com.');
    exit(2);
  }

  final ganakix = GanakixClient(apiKey: key);
  try {
    final reply = await ganakix.panchanga({
      'datetime_utc': '2027-01-14T03:30:00Z',
      'latitude': 28.6139,
      'longitude': 77.209,
      'timezone': 'Asia/Kolkata',
    });
    stdout.writeln(reply['data']);
  } on GanakixError catch (e) {
    stderr.writeln('${e.status} ${e.code}: ${e.message}');
    exit(1);
  }
}
