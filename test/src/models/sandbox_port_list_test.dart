import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('SandboxPortList', () {
    test('model', () {
      final model = SandboxPortList(
        total: 5,
        ports: [],
      );

      final map = model.toMap();
      final result = SandboxPortList.fromMap(map);

      expect(result.total, 5);
      expect(result.ports, []);
    });
  });
}
