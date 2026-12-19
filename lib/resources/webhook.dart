import '../medverse.dart';

class WebhookResource {
  WebhookResource(this._client);
  final MedverseClient _client;
  static const _path = '/api/v1/client/outbound-webhooks';

  String _one(String id) => '$_path/${Uri.encodeComponent(id)}';

  Future<List<WebhookEndpoint>> list() async => [
        for (final j in await _client.call('GET', _path))
          WebhookEndpoint.fromJson(j),
      ];

  /// The answer holds the signing secret. Store it at once; later reads leave it out.
  Future<WebhookEndpoint> create({
    required String name,
    required String url,
    required List<String> eventTypes,
    bool? isActive,
  }) async =>
      WebhookEndpoint.fromJson(
        await _client.call(
          'POST',
          _path,
          json: {
            'name': name,
            'url': url,
            'event_types': eventTypes,
            'is_active': isActive,
          },
        ),
      );

  Future<WebhookEndpoint> get(String id) async =>
      WebhookEndpoint.fromJson(await _client.call('GET', _one(id)));

  /// Changes only the fields you pass.
  Future<WebhookEndpoint> update(
    String id, {
    String? name,
    String? url,
    List<String>? eventTypes,
    bool? isActive,
  }) async =>
      WebhookEndpoint.fromJson(
        await _client.call(
          'PATCH',
          _one(id),
          json: {
            'name': name,
            'url': url,
            'event_types': eventTypes,
            'is_active': isActive,
          },
        ),
      );

  Future<void> delete(String id) => _client.call('DELETE', _one(id));

  Future<List<WebhookDelivery>> deliveries(
    String id, {
    int? limit,
    int? offset,
  }) async {
    final j = await _client.call(
      'GET',
      '${_one(id)}/deliveries',
      query: {'limit': limit, 'offset': offset},
    );
    return [for (final row in j['list']) WebhookDelivery.fromJson(row)];
  }

  /// Makes a new signing secret. The old one stops working.
  Future<WebhookEndpoint> rotateSecret(String id) async =>
      WebhookEndpoint.fromJson(
        await _client.call('POST', '${_one(id)}/rotate-secret', json: {}),
      );
}
