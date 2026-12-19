import 'common.dart';

class WebhookEndpoint {
  WebhookEndpoint.fromJson(Json j)
      : id = j['id'],
        name = j['name'],
        url = j['url'],
        eventTypes = List<String>.from(j['event_types']),
        isActive = j['is_active'],
        secret = j['secret'],
        createdAt = j['created_at'],
        updatedAt = j['updated_at'];
  final String id;
  final String name;
  final String url;
  final List<String> eventTypes;
  final bool isActive;

  /// Only in the answers of create and rotateSecret.
  final String? secret;
  final String? createdAt;
  final String? updatedAt;
}

class WebhookDelivery {
  WebhookDelivery.fromJson(Json j)
      : id = j['id'],
        endpointId = j['endpoint_id'],
        eventId = j['event_id'],
        eventType = j['event_type'],
        payload = j['payload'],
        responseStatusCode = j['response_status_code'],
        responseBody = j['response_body'],
        attemptCount = j['attempt_count'],
        dispatchedAt = j['dispatched_at'],
        succeededAt = j['succeeded_at'],
        failedAt = j['failed_at'],
        lastError = j['last_error'];
  final String id;
  final String? endpointId;
  final String? eventId;
  final String? eventType;

  /// The JSON body that was sent.
  final Json payload;
  final int? responseStatusCode;
  final String? responseBody;
  final int attemptCount;
  final String? dispatchedAt;
  final String? succeededAt;
  final String? failedAt;
  final String? lastError;
}
