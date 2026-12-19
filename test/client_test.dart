import 'dart:io';

import 'package:medverse/medverse.dart';
import 'package:test/test.dart';

import 'mock.dart';

void main() {
  test('errors carry status, message and body', () {
    expect(
      mock(
        402,
        '{"detail":"An active paid membership is required"}',
      ).account.me(),
      throwsA(
        isA<MedverseApiError>()
            .having((e) => e.status, 'status', 402)
            .having(
              (e) => e.message,
              'message',
              'An active paid membership is required',
            )
            .having((e) => e.body, 'body', contains('detail')),
      ),
    );
  });

  test('account, communities and revoke', () async {
    expect(
      (await mock(200, '{"username":"someone"}').account.me()).username,
      'someone',
    );
    expect([line, token], ['GET /api/v1/client/me', 'test-token']);
    final list = await mock(
      200,
      page('{"name":"founders","total_members":3}'),
    ).account.communities(limit: 5);
    expect([list.list[0].totalMembers, list.totalList], [3, 1]);
    expect(line, 'GET /api/v1/client/community/list?limit=5');
    await mock(204, '').account.revokeToken();
    expect(line, 'DELETE /api/v1/client/api-token');
  });

  test(
    'live smoke test, read only',
    () async {
      final c = createClient(
        apiToken: Platform.environment['MEDVERSE_TEST_TOKEN']!,
      );
      expect((await c.account.me()).username, isNotEmpty);
    },
    skip: Platform.environment['MEDVERSE_TEST_TOKEN'] == null
        ? 'MEDVERSE_TEST_TOKEN not set'
        : false,
  );
}
