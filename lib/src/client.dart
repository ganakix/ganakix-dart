/// The HTTP call behind every method: the key in the Authorization header,
/// JSON in and out, and a [GanakixError] for any reply that is not a
/// success. No retry, no cache, no dependency: `dart:io`'s HttpClient,
/// which a caller replaces with its own [Transport] on the web or in a test.
library;

import 'dart:convert';
import 'dart:io';

import 'operations.dart';

/// The API's address, used when no other `baseUrl` is given.
const defaultBaseUrl = 'https://api.ganakix.com/v1';

/// This package's version, sent in the User-Agent header.
const ganakixVersion = '0.1.1';

/// What a transport returns: the status, the headers (lower-case names) and the body text.
class TransportReply {
  /// The HTTP status.
  final int status;

  /// The reply's headers, with lower-case names.
  final Map<String, String> headers;

  /// The reply's body as text.
  final String body;

  /// A reply with its [status], [headers] and [body].
  const TransportReply(this.status, this.headers, this.body);
}

/// Sends one request and returns the reply; pass your own to [GanakixClient] in a test.
typedef Transport = Future<TransportReply> Function(
    String method, Uri url, Map<String, String> headers, String? body);

/// A reply that is not a success: the HTTP status, and the API's error code and message when it sent them.
class GanakixError implements Exception {
  /// The HTTP status.
  final int status;

  /// The API's error code, such as `INVALID_API_KEY`, when it sent one.
  final String? code;

  /// The API's error message, when it sent one.
  final String? message;

  /// The reply's `x-request-id`, to quote when you write to support.
  final String? requestId;

  /// The reply's body: decoded JSON, or the text when it was not JSON.
  final Object? body;

  /// An error for a reply with this [status], [body] and [requestId].
  GanakixError(this.status, this.body, this.requestId)
      : code = _error(body)?['code'] as String?,
        message = _error(body)?['message'] as String?;

  static Map<String, dynamic>? _error(Object? body) {
    if (body is Map && body['error'] is Map) {
      return Map<String, dynamic>.from(body['error'] as Map);
    }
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

/// The full address of a call: [path] with its parameters filled in, and the [query] without null values.
Uri buildUrl(String baseUrl, String path,
    {Map<String, String>? pathParams, Map<String, Object?>? query}) {
  final filled = path.replaceAllMapped(RegExp(r'\{(\w+)\}'), (m) {
    final v = pathParams?[m[1]!];
    if (v == null || v.isEmpty) {
      throw ArgumentError('missing path parameter ${m[1]}');
    }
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

  /// The API's address, [defaultBaseUrl] unless another was given.
  final String baseUrl;
  final Transport _transport;

  /// A client with your [apiKey]. Throws an [ArgumentError] when the key is empty.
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
