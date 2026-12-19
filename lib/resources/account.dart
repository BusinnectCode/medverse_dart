import '../medverse.dart';

class AccountResource {
  AccountResource(this._client);
  final MedverseClient _client;

  /// The username the token belongs to.
  Future<Me> me() async =>
      Me.fromJson(await _client.call('GET', '/api/v1/client/me'));

  /// The communities you are a member of.
  Future<Page<Community>> communities({int? skip, int? limit}) async =>
      Page.fromJson(
        await _client.call(
          'GET',
          '/api/v1/client/community/list',
          query: {'skip': skip, 'limit': limit},
        ),
        Community.fromJson,
      );

  /// Revokes the token this client uses. Every later call answers 401.
  Future<void> revokeToken() =>
      _client.call('DELETE', '/api/v1/client/api-token');
}
