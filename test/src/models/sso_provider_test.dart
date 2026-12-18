import 'package:dart_appwrite/models.dart';
import 'package:dart_appwrite/enums.dart';
import 'package:test/test.dart';

void main() {
  group('SsoProvider', () {
    test('model', () {
      final model = SsoProvider(
        $id: "5e5ea5c16897e",
        $createdAt: "2020-10-15T06:38:00.000+00:00",
        $updatedAt: "2020-10-15T06:38:00.000+00:00",
        teamId: "5e5ea5c16897e",
        type: SsoProviderType.oidc,
        name: "Okta",
        roles: [],
        enabled: true,
        oidcClientId: "0oa8k2f9xQe1Vb3Zd5d7",
        oidcClientSecretSet: true,
        oidcWellKnownURL:
            "https://example.okta.com/.well-known/openid-configuration",
        oidcAuthorizationURL: "",
        oidcTokenURL: "",
        oidcUserInfoURL: "",
      );

      final map = model.toMap();
      final result = SsoProvider.fromMap(map);

      expect(result.$id, "5e5ea5c16897e");
      expect(result.$createdAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.$updatedAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.teamId, "5e5ea5c16897e");
      expect(result.type, SsoProviderType.oidc);
      expect(result.name, "Okta");
      expect(result.roles, []);
      expect(result.enabled, true);
      expect(result.oidcClientId, "0oa8k2f9xQe1Vb3Zd5d7");
      expect(result.oidcClientSecretSet, true);
      expect(
        result.oidcWellKnownURL,
        "https://example.okta.com/.well-known/openid-configuration",
      );
      expect(result.oidcAuthorizationURL, "");
      expect(result.oidcTokenURL, "");
      expect(result.oidcUserInfoURL, "");
    });
  });
}
