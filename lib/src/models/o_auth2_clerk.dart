part of '../../models.dart';

/// OAuth2Clerk
class OAuth2Clerk implements Model {
  /// OAuth2 provider ID.
  final String $id;

  /// OAuth2 provider is active and can be used to create sessions.
  final bool enabled;

  /// Clerk OAuth2 client ID.
  final String clientId;

  /// Clerk OAuth2 client secret.
  final String clientSecret;

  /// Clerk Frontend API domain.
  final String endpoint;

  OAuth2Clerk({
    required this.$id,
    required this.enabled,
    required this.clientId,
    required this.clientSecret,
    required this.endpoint,
  });
  factory OAuth2Clerk.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      'enabled': false,
      'clientId': "",
      'clientSecret': "",
      'endpoint': "",
      ...map,
    };

    return OAuth2Clerk(
      $id: map['\$id'].toString(),
      enabled: map['enabled'],
      clientId: map['clientId'].toString(),
      clientSecret: map['clientSecret'].toString(),
      endpoint: map['endpoint'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "enabled": enabled,
      "clientId": clientId,
      "clientSecret": clientSecret,
      "endpoint": endpoint,
    };
  }
}
