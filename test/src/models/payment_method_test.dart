import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('PaymentMethod', () {
    test('model', () {
      final model = PaymentMethod(
        $id: "5e5ea5c16897e",
        $createdAt: "2020-10-15T06:38:00.000+00:00",
        $updatedAt: "2020-10-15T06:38:00.000+00:00",
        $permissions: [],
        providerMethodId: "abdk3ed3sdkfj",
        clientSecret: "seti_ddfe",
        providerUserId: "abdk3ed3sdkfj",
        userId: "5e5ea5c16897e",
        xdefault: true,
        expired: true,
        failed: true,
      );

      final map = model.toMap();
      final result = PaymentMethod.fromMap(map);

      expect(result.$id, "5e5ea5c16897e");
      expect(result.$createdAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.$updatedAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.$permissions, []);
      expect(result.providerMethodId, "abdk3ed3sdkfj");
      expect(result.clientSecret, "seti_ddfe");
      expect(result.providerUserId, "abdk3ed3sdkfj");
      expect(result.userId, "5e5ea5c16897e");
      expect(result.xdefault, true);
      expect(result.expired, true);
      expect(result.failed, true);
    });
  });
}
