/// Medverse SDK for Dart and Flutter.
library;

import 'dart:convert';

import 'package:http/http.dart' as http;

import 'resources/account.dart';
import 'resources/blog.dart';
import 'resources/chat.dart';
import 'resources/micropost.dart';
import 'resources/webhook.dart';
import 'schemas/schemas.dart';

export 'resources/account.dart';
export 'resources/blog.dart';
export 'resources/chat.dart';
export 'resources/micropost.dart';
export 'resources/webhook.dart';
export 'schemas/schemas.dart';

const defaultBaseUrl = 'https://api.medverse.com';

/// Create it on a server; the token stays there.
class MedverseClient {
  MedverseClient({
    required this.apiToken,
    String baseUrl = defaultBaseUrl,
    http.Client? httpClient,
  })  : baseUrl = baseUrl.replaceAll(RegExp(r'/+$'), ''),
        _http = httpClient ?? http.Client();

  final String apiToken;
  final String baseUrl;
  final http.Client _http;

  late final account = AccountResource(this);
  late final blog = BlogResource(this);
  late final chat = ChatResource(this);
  late final micropost = MicropostResource(this);
  late final webhook = WebhookResource(this);

  /// Closes the connections. The client cannot be used afterwards.
  void close() => _http.close();

  /// The address of a path. Query values that are null are left out.
  Uri uri(String path, [Map<String, Object?> query = const {}]) {
    final set = {
      for (final e in query.entries)
        if (e.value != null) e.key: '${e.value}',
    };
    final url = Uri.parse('$baseUrl$path');
    return set.isEmpty ? url : url.replace(queryParameters: set);
  }

  /// Sends a JSON body, or none when it is null. Top-level values that are null are left out.
  Future<dynamic> call(
    String method,
    String path, {
    Map<String, Object?> query = const {},
    Map<String, Object?>? json,
  }) {
    final req = http.Request(method, uri(path, query));
    if (json != null) {
      req.headers['Content-Type'] = 'application/json';
      req.body = jsonEncode({
        for (final e in json.entries)
          if (e.value != null) e.key: e.value,
      });
    }
    return send(req);
  }

  Future<dynamic> send(http.BaseRequest req) async {
    req.headers['USER-API-TOKEN'] = apiToken;
    final res = await http.Response.fromStream(await _http.send(req));
    final body = utf8.decode(res.bodyBytes, allowMalformed: true);
    if (res.statusCode >= 400) {
      String? message;
      try {
        message = (jsonDecode(body) as Map)['detail'] as String?;
      } catch (_) {}
      throw MedverseApiError(
        message ?? 'Request failed with ${res.statusCode}',
        res.statusCode,
        body,
      );
    }
    return body.isEmpty ? null : jsonDecode(body);
  }
}

/// Creates a client in the same style as the other SDKs.
MedverseClient createClient({
  required String apiToken,
  String baseUrl = defaultBaseUrl,
  http.Client? httpClient,
}) =>
    MedverseClient(
      apiToken: apiToken,
      baseUrl: baseUrl,
      httpClient: httpClient,
    );
