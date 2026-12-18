import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('RuntimeLogList', () {
    test('model', () {
      final model = RuntimeLogList(
        total: 5,
        logs: [],
      );

      final map = model.toMap();
      final result = RuntimeLogList.fromMap(map);

      expect(result.total, 5);
      expect(result.logs, []);
    });
  });
}
