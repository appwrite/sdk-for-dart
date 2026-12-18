import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('FunctionFrameworkList', () {
    test('model', () {
      final model = FunctionFrameworkList(
        total: 5,
        frameworks: [],
      );

      final map = model.toMap();
      final result = FunctionFrameworkList.fromMap(map);

      expect(result.total, 5);
      expect(result.frameworks, []);
    });
  });
}
