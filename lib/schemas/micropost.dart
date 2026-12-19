import 'common.dart';

enum PostType {
  text('TEXT'),
  media('MEDIA'),
  poll('POLL'),
  ama('AMA'),
  link('LINK');

  const PostType(this.value);
  final String value;
}

/// The image or video of a media post.
class FilePayload {
  FilePayload({
    required this.filename,
    required this.bytes,
    this.mimeType = 'application/octet-stream',
  });
  final String filename;
  final List<int> bytes;
  final String mimeType;
}

class Vote {
  Vote.fromJson(Json j) : userVoted = j['user_voted'];
  final bool userVoted;
}
