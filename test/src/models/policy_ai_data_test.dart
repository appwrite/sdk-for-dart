import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('PolicyAiData', () {
    test('model', () {
      final model = PolicyAiData(
        $id: "password-dictionary",
        retention: true,
        regions: [],
        training: true,
      );

      final map = model.toMap();
      final result = PolicyAiData.fromMap(map);

      expect(result.$id, "password-dictionary");
      expect(result.retention, true);
      expect(result.regions, []);
      expect(result.training, true);
    });
  });
}
