import 'package:medverse/medverse.dart';
import 'package:test/test.dart';

import 'mock.dart';

const created = '{"public_id":"p1","link":"/post/p1"}';

void main() {
  test('create sends a form and leaves out what is not set', () async {
    final post = await mock(201, created).micropost.create(
          title: 'Hello',
          body: 'First post',
          tags: ['product', 'ai'],
          isPromotion: true,
        );
    expect([post.publicId, post.link], ['p1', '/post/p1']);
    expect(line, 'POST /api/v1/client/micropost');
    expect(
      body,
      allOf(
        contains(field('title', 'Hello')),
        contains(field('post_type', 'TEXT')),
        contains(field('tags', '["product","ai"]')),
        contains(field('is_promotion', 'true')),
        isNot(contains('allow_comments')),
      ),
    );
  });

  test('create sends a file and the parent ids', () async {
    await mock(201, created).micropost.create(
          body: 'Nice',
          postType: PostType.media,
          parentMicropostPublicId: 'p1',
          parentMicropostCommentPublicId: 'c1',
          file: FilePayload(
            filename: 'a.png',
            bytes: [97, 98, 99],
            mimeType: 'image/png',
          ),
        );
    expect(
      body,
      allOf(
        contains(field('parent_micropost_public_id', 'p1')),
        contains(field('parent_micropost_comment_public_id', 'c1')),
        contains('content-type: image/png'),
        contains('name="file"; filename="a.png"\r\n\r\nabc\r\n'),
      ),
    );
  });

  test('delete and vote name the post in the query', () async {
    await mock(204, '').micropost.delete('a b');
    expect(line, 'DELETE /api/v1/client/micropost?public_id=a+b');
    expect(
      (await mock(200, '{"user_voted":true}').micropost.vote(id)).userVoted,
      isTrue,
    );
    expect(line, 'PATCH /api/v1/client/micropost/vote?public_id=$id');
  });

  test('chat sends a group message', () async {
    final m = await mock(
      201,
      '{"public_id":"m1","link":"/chat/thread/7"}',
    ).chat.sendMessage('7', 'Hello');
    expect(m.link, '/chat/thread/7');
    expect(line, 'POST /api/v1/client/chat/thread/message');
    expect(body, '{"thread_public_id":"7","message":"Hello"}');
  });
}
