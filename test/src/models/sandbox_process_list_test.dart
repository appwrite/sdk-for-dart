import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('SandboxProcessList', () {
    test('model', () {
      final model = SandboxProcessList(
        total: 5,
        processes: [],
      );

      final map = model.toMap();
      final result = SandboxProcessList.fromMap(map);

      expect(result.total, 5);
      expect(result.processes, []);
    });
  });
}
