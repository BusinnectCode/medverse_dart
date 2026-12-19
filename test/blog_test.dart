import 'package:test/test.dart';

import 'mock.dart';

const blog =
    '{"id":"$id","title":"T","slug":"t","body":"B","category":"GUIDE","status":"DRAFT","vote_count":2}';

void main() {
  test('published articles are listed and read by slug', () async {
    final r = await mock(
      200,
      page(blog),
    ).blog.list(category: 'GUIDE', language: 'EN', limit: 5);
    expect(r.list[0].voteCount, 2);
    expect(
      line,
      'GET /api/v1/client/admin/blog/list?category=GUIDE&language=EN&limit=5',
    );
    expect(await mock(200, 'null').blog.get('none'), isNull);
    expect(line, 'GET /api/v1/client/admin/blog?slug=none');
  });
}
