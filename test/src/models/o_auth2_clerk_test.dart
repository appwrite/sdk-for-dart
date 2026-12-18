import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('OAuth2Clerk', () {
    test('model', () {
      final model = OAuth2Clerk(
        $id: "github",
        enabled: true,
        clientId: "0000000000000000",
        clientSecret: "00000000000000000000000000000000",
        endpoint: "clerk.example.com",
      );

      final map = model.toMap();
      final result = OAuth2Clerk.fromMap(map);

      expect(result.$id, "github");
      expect(result.enabled, true);
      expect(result.clientId, "0000000000000000");
      expect(result.clientSecret, "00000000000000000000000000000000");
      expect(result.endpoint, "clerk.example.com");
    });
  });
}
