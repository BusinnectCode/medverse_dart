import '../medverse.dart';

class BlogResource {
  BlogResource(this._client);
  final MedverseClient _client;

  /// Lists published articles.
  Future<Page<PublishedBlog>> list({
    String? title,
    String? category,
    String? language,
    int? skip,
    int? limit,
  }) async =>
      Page.fromJson(
        await _client.call(
          'GET',
          '/api/v1/client/admin/blog/list',
          query: {
            'title': title,
            'category': category,
            'language': language,
            'skip': skip,
            'limit': limit,
          },
        ),
        PublishedBlog.fromJson,
      );

  /// Reads one published article, or null when there is none with this slug.
  Future<PublishedBlog?> get(String slug) async {
    final j = await _client.call(
      'GET',
      '/api/v1/client/admin/blog',
      query: {'slug': slug},
    );
    return j == null ? null : PublishedBlog.fromJson(j);
  }
}
