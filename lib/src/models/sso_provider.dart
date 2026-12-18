part of '../../models.dart';

/// SSOProvider
class SsoProvider implements Model {
  /// Identity provider ID.
  final String $id;

  /// Identity provider creation time in ISO 8601 format.
  final String $createdAt;

  /// Identity provider update time in ISO 8601 format.
  final String $updatedAt;

  /// ID of the team the identity provider signs people in to.
  final String teamId;

  /// Protocol the identity provider speaks.
  final enums.SsoProviderType type;

  /// Name people see when they choose how to sign in.
  final String name;

  /// Roles people get when they join the team through this identity provider.
  final List<String> roles;

  /// Whether people can sign in through the identity provider.
  final bool enabled;

  /// Client ID of the OpenID Connect application registered at the identity provider.
  final String oidcClientId;

  /// Whether an OpenID Connect client secret is stored. The secret itself is never returned.
  final bool oidcClientSecretSet;

  /// OpenID Connect discovery URL.
  final String oidcWellKnownURL;

  /// OpenID Connect authorization endpoint, overriding the one from the discovery URL.
  final String oidcAuthorizationURL;

  /// OpenID Connect token endpoint, overriding the one from the discovery URL.
  final String oidcTokenURL;

  /// OpenID Connect user info endpoint, overriding the one from the discovery URL.
  final String oidcUserInfoURL;

  SsoProvider({
    required this.$id,
    required this.$createdAt,
    required this.$updatedAt,
    required this.teamId,
    required this.type,
    required this.name,
    required this.roles,
    required this.enabled,
    required this.oidcClientId,
    required this.oidcClientSecretSet,
    required this.oidcWellKnownURL,
    required this.oidcAuthorizationURL,
    required this.oidcTokenURL,
    required this.oidcUserInfoURL,
  });
  factory SsoProvider.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      '\$createdAt': "",
      '\$updatedAt': "",
      'teamId': "",
      'type': "oidc",
      'name': "",
      'roles': [],
      'enabled': false,
      'oidcClientId': "",
      'oidcClientSecretSet': false,
      'oidcWellKnownURL': "",
      'oidcAuthorizationURL': "",
      'oidcTokenURL': "",
      'oidcUserInfoURL': "",
      ...map,
    };

    return SsoProvider(
      $id: map['\$id'].toString(),
      $createdAt: map['\$createdAt'].toString(),
      $updatedAt: map['\$updatedAt'].toString(),
      teamId: map['teamId'].toString(),
      type: enums.SsoProviderType.values.firstWhere(
        (e) => e.value == map['type'],
      ),
      name: map['name'].toString(),
      roles: List.from(map['roles'] ?? []),
      enabled: map['enabled'],
      oidcClientId: map['oidcClientId'].toString(),
      oidcClientSecretSet: map['oidcClientSecretSet'],
      oidcWellKnownURL: map['oidcWellKnownURL'].toString(),
      oidcAuthorizationURL: map['oidcAuthorizationURL'].toString(),
      oidcTokenURL: map['oidcTokenURL'].toString(),
      oidcUserInfoURL: map['oidcUserInfoURL'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "\$createdAt": $createdAt,
      "\$updatedAt": $updatedAt,
      "teamId": teamId,
      "type": type.value,
      "name": name,
      "roles": roles,
      "enabled": enabled,
      "oidcClientId": oidcClientId,
      "oidcClientSecretSet": oidcClientSecretSet,
      "oidcWellKnownURL": oidcWellKnownURL,
      "oidcAuthorizationURL": oidcAuthorizationURL,
      "oidcTokenURL": oidcTokenURL,
      "oidcUserInfoURL": oidcUserInfoURL,
    };
  }
}
