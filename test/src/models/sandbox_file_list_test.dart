import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('SandboxFileList', () {
    test('model', () {
      final model = SandboxFileList(
        total: 5,
        files: [],
      );

      final map = model.toMap();
      final result = SandboxFileList.fromMap(map);

      expect(result.total, 5);
      expect(result.files, []);
    });
  });
}
