import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('SandboxExecution', () {
    test('model', () {
      final model = SandboxExecution(
        exitCode: 0,
        stdout: "hello\n",
        stderr: "",
        truncated: true,
        duration: 0.042,
      );

      final map = model.toMap();
      final result = SandboxExecution.fromMap(map);

      expect(result.exitCode, 0);
      expect(result.stdout, "hello\n");
      expect(result.stderr, "");
      expect(result.truncated, true);
      expect(result.duration, 0.042);
    });
  });
}
