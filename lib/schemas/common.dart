/// Thrown for every non-success answer, with the HTTP status and the raw response body.
class MedverseApiError implements Exception {
  MedverseApiError(this.message, this.status, this.body);
  final String message;
  final int status;
  final String body;

  @override
  String toString() => 'MedverseApiError($status): $message';
}

typedef Json = Map<String, dynamic>;

/// A public id and a link, the answer to a new post or a sent message.
class Created {
  Created.fromJson(Json j)
      : publicId = j['public_id'],
        link = j['link'];
  final String publicId;
  final String link;
}

class Page<T> {
  Page.fromJson(Json j, T Function(Json) row)
      : list = [for (final r in j['list']) row(r)],
        totalList = j['total_list'],
        totalPages = j['total_pages'];
  final List<T> list;
  final int totalList;
  final int totalPages;
}
