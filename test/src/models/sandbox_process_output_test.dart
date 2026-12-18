import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('SandboxProcessOutput', () {
    test('model', () {
      final model = SandboxProcessOutput(
        data: "ready on port 3000\n",
        offset: 0,
        nextOffset: 19,
        running: true,
      );

      final map = model.toMap();
      final result = SandboxProcessOutput.fromMap(map);

      expect(result.data, "ready on port 3000\n");
      expect(result.offset, 0);
      expect(result.nextOffset, 19);
      expect(result.running, true);
    });
  });
}
