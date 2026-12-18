import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('SandboxPort', () {
    test('model', () {
      final model = SandboxPort(
        port: 3000,
        listening: true,
        exposed: true,
        url: "https://4b1e9c07d2a35f86e0c1-3000.fra.appwrite.space",
      );

      final map = model.toMap();
      final result = SandboxPort.fromMap(map);

      expect(result.port, 3000);
      expect(result.listening, true);
      expect(result.exposed, true);
      expect(
        result.url,
        "https://4b1e9c07d2a35f86e0c1-3000.fra.appwrite.space",
      );
    });
  });
}
