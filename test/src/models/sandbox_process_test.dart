import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('SandboxProcess', () {
    test('model', () {
      final model = SandboxProcess(
        $id: "1",
        command: "npm run dev",
        pty: true,
        running: true,
        cols: 80,
        rows: 24,
        startedAt: "2020-10-15T06:38:00.000+00:00",
      );

      final map = model.toMap();
      final result = SandboxProcess.fromMap(map);

      expect(result.$id, "1");
      expect(result.command, "npm run dev");
      expect(result.pty, true);
      expect(result.running, true);
      expect(result.cols, 80);
      expect(result.rows, 24);
      expect(result.startedAt, "2020-10-15T06:38:00.000+00:00");
    });
  });
}
