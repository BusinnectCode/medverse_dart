import 'common.dart';

/// A published article, as any reader sees it. The body is empty in a list.
class PublishedBlog {
  PublishedBlog.fromJson(Json j)
      : id = j['id'],
        title = j['title'],
        slug = j['slug'],
        body = j['body'] ?? '',
        category = j['category'],
        summary = j['summary'] ?? '',
        cover = j['cover'],
        isFeatured = j['is_featured'] ?? false,
        isUnlisted = j['is_unlisted'] ?? false,
        language = j['language'],
        publishedAt = j['published_at'],
        updatedAt = j['updated_at'],
        voteCount = j['vote_count'] ?? 0,
        author = j['author'] == null ? null : BlogAuthor.fromJson(j['author']);
  final String? id;
  final String title;
  final String slug;
  final String body;
  final String category;
  final String summary;
  final String? cover;
  final bool isFeatured;
  final bool isUnlisted;
  final String? language;
  final String? publishedAt;
  final String? updatedAt;
  final int voteCount;

  /// Null when the article is by the platform itself.
  final BlogAuthor? author;
}

class BlogAuthor {
  BlogAuthor.fromJson(Json j)
      : username = j['username'],
        userProfession = j['user_profession'],
        businessName = j['business_name'],
        profileImage = j['profile_image'],
        isVerified = j['is_verified'] ?? false;
  final String username;
  final String? userProfession;
  final String? businessName;
  final String? profileImage;
  final bool isVerified;
}
