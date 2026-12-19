import 'dart:convert';

import 'package:medverse/medverse.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

const id = '11111111-2222-3333-4444-555555555555';

/// The last request: method with path, token and body.
late String line;
late String? token;
late String body;

/// A client whose calls never leave the process and always get this answer.
MedverseClient mock(int status, String answer) => createClient(
      apiToken: 'test-token',
      baseUrl: 'https://x.test/',
      httpClient: MockClient.streaming((req, bodyStream) async {
        line =
            '${req.method} ${req.url.path}${req.url.hasQuery ? '?${req.url.query}' : ''}';
        token = req.headers['USER-API-TOKEN'];
        body = utf8.decode(await bodyStream.toBytes());
        return http.StreamedResponse(Stream.value(utf8.encode(answer)), status);
      }),
    );

String page(String row) => '{"list":[$row],"total_list":1,"total_pages":1}';

String field(String name, String value) => 'name="$name"\r\n\r\n$value\r\n';
