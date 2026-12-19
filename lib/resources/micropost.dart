import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import '../medverse.dart';

class MicropostResource {
  MicropostResource(this._client);
  final MedverseClient _client;
  static const _path = '/api/v1/client/micropost';

  /// Creates a post, a comment or a nested response. Only [body] is needed on a comment; a post also needs a [title].
  ///
  /// [parentMicropostPublicId] is the post to comment on, and [parentMicropostCommentPublicId] the comment to respond to.
  /// [allowComments] left out means comments are on. [tags] holds up to three keys from the fixed tag list.
  /// [externalLink] is for link posts, the poll options for polls, the ama options for AMAs and [file] for media posts.
  Future<Created> create({
    required String body,
    String? title,
    PostType postType = PostType.text,
    String? communityName,
    String? parentMicropostPublicId,
    String? parentMicropostCommentPublicId,
    bool? allowComments,
    bool? isAiGenerated,
    bool? isPromotion,
    List<String>? tags,
    String? externalLink,
    List<String>? pollOptions,
    bool? pollMultiple,
    int? pollDurationHours,
    String? amaStartsAt,
    int? amaDurationHours,
    FilePayload? file,
  }) async {
    final fields = <String, Object?>{
      'body': body,
      'title': title,
      'post_type': postType.value,
      'community_name': communityName,
      'parent_micropost_public_id': parentMicropostPublicId,
      'parent_micropost_comment_public_id': parentMicropostCommentPublicId,
      'allow_comments': allowComments,
      'is_ai_generated': isAiGenerated,
      'is_promotion': isPromotion,
      'tags': tags == null ? null : jsonEncode(tags),
      'external_link': externalLink,
      'poll_options': pollOptions == null ? null : jsonEncode(pollOptions),
      'poll_multiple': pollMultiple,
      'poll_duration_hours': pollDurationHours,
      'ama_starts_at': amaStartsAt,
      'ama_duration_hours': amaDurationHours,
    };
    final req = http.MultipartRequest('POST', _client.uri(_path));
    for (final e in fields.entries) {
      if (e.value != null) req.fields[e.key] = '${e.value}';
    }
    if (file != null) {
      req.files.add(
        http.MultipartFile.fromBytes(
          'file',
          file.bytes,
          filename: file.filename,
          contentType: MediaType.parse(file.mimeType),
        ),
      );
    }
    return Created.fromJson(await _client.send(req));
  }

  /// Deletes a post or a comment you own.
  Future<void> delete(String publicId) =>
      _client.call('DELETE', _path, query: {'public_id': publicId});

  /// Votes, or takes your vote back when you already voted.
  Future<Vote> vote(String publicId) async => Vote.fromJson(
        await _client
            .call('PATCH', '$_path/vote', query: {'public_id': publicId}),
      );
}
