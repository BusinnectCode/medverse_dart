import 'package:test/test.dart';

import 'mock.dart';

const path = '/api/v1/client/outbound-webhooks';
const hook =
    '{"id":"$id","name":"n","url":"https://x.test","event_types":["COMMENT_CREATED"],"is_active":true,"secret":"s"}';

void main() {
  test('list, create, get, update and delete', () async {
    final hooks = await mock(200, '[$hook]').webhook.list();
    expect(hooks[0].eventTypes, ['COMMENT_CREATED']);
    expect(line, 'GET $path');
    final made = await mock(201, hook).webhook.create(
      name: 'n',
      url: 'https://x.test',
      eventTypes: ['COMMENT_CREATED'],
    );
    expect([made.secret, line], ['s', 'POST $path']);
    expect(
      body,
      '{"name":"n","url":"https://x.test","event_types":["COMMENT_CREATED"]}',
    );
    expect((await mock(200, hook).webhook.get(id)).isActive, isTrue);
    expect(line, 'GET $path/$id');
    await mock(200, hook).webhook.update(id, isActive: false);
    expect([line, body], ['PATCH $path/$id', '{"is_active":false}']);
    await mock(204, '').webhook.delete(id);
    expect(line, 'DELETE $path/$id');
  });

  test('deliveries and rotate secret', () async {
    final d = await mock(
      200,
      '{"list":[{"id":"d","payload":{"event_id":"e"},"attempt_count":1}]}',
    ).webhook.deliveries(id, limit: 10);
    expect(d[0].payload['event_id'], 'e');
    expect(line, 'GET $path/$id/deliveries?limit=10');
    expect((await mock(200, hook).webhook.rotateSecret(id)).secret, 's');
    expect(line, 'POST $path/$id/rotate-secret');
  });
}
