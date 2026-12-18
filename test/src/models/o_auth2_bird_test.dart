import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('OAuth2Bird', () {
    test('model', () {
      final model = OAuth2Bird(
        $id: "github",
        enabled: true,
        clientId: "oac_01m7sv000000000000008r9qt6",
        clientSecret: "D6XGgt0000000000000000000000000000000l7JvQ8",
      );

      final map = model.toMap();
      final result = OAuth2Bird.fromMap(map);

      expect(result.$id, "github");
      expect(result.enabled, true);
      expect(result.clientId, "oac_01m7sv000000000000008r9qt6");
      expect(
        result.clientSecret,
        "D6XGgt0000000000000000000000000000000l7JvQ8",
      );
    });
  });
}
