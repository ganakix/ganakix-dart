/// The HTTP call behind every method: the key in the Authorization header,
/// JSON in and out, and a [GanakixError] for any reply that is not a
/// success. No retry, no cache, no dependency: `dart:io`'s HttpClient,
/// which a caller replaces with its own [Transport] on the web or in a test.
library;

import 'dart:convert';
import 'dart:io';

import 'operations.dart';

const defaultBaseUrl = 'https://api.ganakix.com/v1';
const ganakixVersion = '0.1.0';

/// What a transport returns: the status, the headers (lower-case names) and the body text.
class TransportReply {
  final int status;
  final Map<String, String> headers;
  final String body;
  const TransportReply(this.status, this.headers, this.body);
}

typedef Transport = Future<TransportReply> Function(
    String method, Uri url, Map<String, String> headers, String? body);

/// A reply that is not a success: the HTTP status, and the API's error code and message when it sent them.
class GanakixError implements Exception {
  final int status;
  final String? code;
  final String? message;
  final String? requestId;
  final Object? body;

  GanakixError(this.status, this.body, this.requestId)
      : code = _error(body)?['code'] as String?,
        message = _error(body)?['message'] as String?;

  static Map<String, dynamic>? _error(Object? body) {
    if (body is Map && body['error'] is Map)
      return Map<String, dynamic>.from(body['error'] as Map);
    return null;
  }

  @override
  String toString() =>
      'GanakixError: $status${code == null ? '' : ' $code'}${message == null ? '' : ': $message'}';
}

Future<TransportReply> _ioTransport(
    String method, Uri url, Map<String, String> headers, String? body) async {
  final client = HttpClient();
  try {
    final req = await client.openUrl(method, url);
    headers.forEach(req.headers.set);
    if (body != null) {
      final bytes = utf8.encode(body);
      req.contentLength = bytes.length;
      req.add(bytes);
    }
    final res = await req.close();
    final text = await res.transform(utf8.decoder).join();
    final out = <String, String>{};
    res.headers
        .forEach((name, values) => out[name.toLowerCase()] = values.join(','));
    return TransportReply(res.statusCode, out, text);
  } finally {
    client.close();
  }
}

Uri buildUrl(String baseUrl, String path,
    {Map<String, String>? pathParams, Map<String, Object?>? query}) {
  final filled = path.replaceAllMapped(RegExp(r'\{(\w+)\}'), (m) {
    final v = pathParams?[m[1]!];
    if (v == null || v.isEmpty)
      throw ArgumentError('missing path parameter ${m[1]}');
    return Uri.encodeComponent(v);
  });
  final pairs = <String>[
    for (final e in (query ?? const <String, Object?>{}).entries)
      if (e.value != null)
        '${Uri.encodeQueryComponent(e.key)}=${Uri.encodeComponent(e.value.toString())}',
  ];
  final base = baseUrl.replaceAll(RegExp(r'/+$'), '');
  return Uri.parse('$base$filled${pairs.isEmpty ? '' : '?${pairs.join('&')}'}');
}

/// The Ganakix API client: one method per route (see operations.dart).
///
///     final ganakix = GanakixClient(apiKey: Platform.environment['GANAKIX_API_KEY']!);
///     final reply = await ganakix.panchanga({'datetime_utc': '...', 'latitude': 0, 'longitude': 0});
class GanakixClient extends GanakixOperations {
  final String _apiKey;
  final String baseUrl;
  final Transport _transport;

  GanakixClient(
      {required String apiKey,
      this.baseUrl = defaultBaseUrl,
      Transport? transport})
      : _apiKey = apiKey,
        _transport = transport ?? _ioTransport {
    if (apiKey.isEmpty) throw ArgumentError('apiKey is required');
  }

  @override
  String toString() => 'GanakixClient(baseUrl: $baseUrl)';

  @override
  Future<Json> send(String method, String path,
      {Map<String, String>? pathParams,
      Map<String, Object?>? query,
      Object? body,
      String? requestId}) async {
    final headers = <String, String>{
      'authorization': 'Bearer $_apiKey',
      'accept': 'application/json',
      'user-agent': 'ganakix-dart/$ganakixVersion',
      if (body != null) 'content-type': 'application/json',
      if (requestId != null) 'x-request-id': requestId,
    };
    final reply = await _transport(
        method,
        buildUrl(baseUrl, path, pathParams: pathParams, query: query),
        headers,
        body == null ? null : jsonEncode(body));
    Object? parsed;
    try {
      parsed = reply.body.isEmpty ? null : jsonDecode(reply.body);
    } on FormatException {
      parsed = reply.body;
    }
    if (reply.status < 200 || reply.status > 299) {
      throw GanakixError(reply.status, parsed, reply.headers['x-request-id']);
    }
    return Map<String, dynamic>.from(parsed as Map);
  }
}
