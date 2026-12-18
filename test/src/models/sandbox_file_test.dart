import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('SandboxFile', () {
    test('model', () {
      final model = SandboxFile(
        name: "index.js",
        type: "file",
        size: 1024,
      );

      final map = model.toMap();
      final result = SandboxFile.fromMap(map);

      expect(result.name, "index.js");
      expect(result.type, "file");
      expect(result.size, 1024);
    });
  });
}
