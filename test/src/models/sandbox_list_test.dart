import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('SandboxList', () {
    test('model', () {
      final model = SandboxList(
        total: 5,
        sandboxes: [],
      );

      final map = model.toMap();
      final result = SandboxList.fromMap(map);

      expect(result.total, 5);
      expect(result.sandboxes, []);
    });
  });
}
