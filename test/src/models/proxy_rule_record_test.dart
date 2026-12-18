import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('ProxyRuleRecord', () {
    test('model', () {
      final model = ProxyRuleRecord(
        $id: "5e5ea5c16897e",
        $createdAt: "2020-10-15T06:38:00.000+00:00",
        $updatedAt: "2020-10-15T06:38:00.000+00:00",
        type: "CNAME",
        name: "appwrite.company.com",
        expected: "appwrite.network",
        current: [],
        status: "verified",
        message: "",
        xrequired: true,
      );

      final map = model.toMap();
      final result = ProxyRuleRecord.fromMap(map);

      expect(result.$id, "5e5ea5c16897e");
      expect(result.$createdAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.$updatedAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.type, "CNAME");
      expect(result.name, "appwrite.company.com");
      expect(result.expected, "appwrite.network");
      expect(result.current, []);
      expect(result.status, "verified");
      expect(result.message, "");
      expect(result.xrequired, true);
    });
  });
}
