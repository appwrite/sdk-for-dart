import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('BillingAddress', () {
    test('model', () {
      final model = BillingAddress(
        $id: "eu-fr",
        userId: "5e5ea5c16897e",
        streetAddress: "13th Avenue",
        country: "USA",
        city: "",
      );

      final map = model.toMap();
      final result = BillingAddress.fromMap(map);

      expect(result.$id, "eu-fr");
      expect(result.userId, "5e5ea5c16897e");
      expect(result.streetAddress, "13th Avenue");
      expect(result.country, "USA");
      expect(result.city, "");
    });
  });
}
