// Live smoke test: one /birth-chart call. Needs GANAKIX_API_KEY;
// GANAKIX_BASE_URL is optional. Never prints the key.
//
//   dart run example/smoke.dart
import 'dart:io';

import 'package:ganakix/ganakix.dart';

/// A made-up chart, not a real person's birth details.
const chart = <String, Object?>{
  'datetime_utc': '1992-08-14T09:30:00Z',
  'latitude': 40.7128,
  'longitude': -74.006,
  'timezone': 'America/New_York',
};

Future<void> main() async {
  final key = Platform.environment['GANAKIX_API_KEY'] ?? '';
  if (key.isEmpty) {
    stderr.writeln(
        'Set GANAKIX_API_KEY (and GANAKIX_BASE_URL for another server).');
    exit(2);
  }
  final base = Platform.environment['GANAKIX_BASE_URL'] ?? '';
  final ganakix = base.isEmpty
      ? GanakixClient(apiKey: key)
      : GanakixClient(apiKey: key, baseUrl: base);
  try {
    final reply = await ganakix.birthChart(chart);
    final data = reply['data'];
    if (reply['success'] != true || data == null) {
      stdout.writeln('failed: the reply has no data');
      exit(1);
    }
    final fields = data is Map ? data.length : 0;
    stdout.writeln('ok: request_id=${reply['request_id']} '
        'version=${reply['version']} data fields=$fields');
    exit(0);
  } on GanakixError catch (e) {
    stdout.writeln(
        'failed: status=${e.status} code=${e.code} request_id=${e.requestId}');
    exit(1);
  } on Exception catch (e) {
    stdout.writeln('failed: $e');
    exit(1);
  }
}
