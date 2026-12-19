import 'common.dart';

class Me {
  Me.fromJson(Json j) : username = j['username'];
  final String username;
}

class Community {
  Community.fromJson(Json j)
      : id = j['id'],
        name = j['name'],
        displayName = j['display_name'],
        description = j['description'],
        image = j['image'],
        profession = j['profession'],
        isPrivate = j['is_private'] ?? false,
        userIsOwner = j['user_is_owner'] ?? false,
        totalMembers = j['total_members'] ?? 0,
        postPolicy = j['post_policy'] ?? 'MEMBERS',
        allowedTags = List<String>.from(j['allowed_tags'] ?? const []),
        createdAt = j['created_at'];
  final String? id;
  final String name;
  final String? displayName;
  final String? description;
  final String? image;

  /// The profession the community is for, such as PHARMACIST.
  final String? profession;
  final bool isPrivate;
  final bool userIsOwner;
  final int totalMembers;

  /// MEMBERS, or MODERATORS when only the owner and moderators may start a post.
  final String postPolicy;

  /// Empty means every tag may be used.
  final List<String> allowedTags;
  final String? createdAt;
}
