import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('ProxyRuleRecordRegion', () {
    test('model', () {
      final model = ProxyRuleRecordRegion(
        id: "fra",
        name: "Frankfurt",
        status: "verified",
        current: [],
      );

      final map = model.toMap();
      final result = ProxyRuleRecordRegion.fromMap(map);

      expect(result.id, "fra");
      expect(result.name, "Frankfurt");
      expect(result.status, "verified");
      expect(result.current, []);
    });
  });
}
