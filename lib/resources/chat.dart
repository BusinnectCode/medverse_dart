import '../medverse.dart';

class ChatResource {
  ChatResource(this._client);
  final MedverseClient _client;

  /// Sends a text message as you to a group you belong to. The id is the one in its address, /chat/thread/{id}.
  Future<Created> sendMessage(String threadPublicId, String message) async =>
      Created.fromJson(
        await _client.call(
          'POST',
          '/api/v1/client/chat/thread/message',
          json: {'thread_public_id': threadPublicId, 'message': message},
        ),
      );
}
