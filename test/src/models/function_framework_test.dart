import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('FunctionFramework', () {
    test('model', () {
      final model = FunctionFramework(
        key: "express",
        name: "Express",
        runtimes: [],
        entrypoint: "server.js",
        installCommand: "npm install",
      );

      final map = model.toMap();
      final result = FunctionFramework.fromMap(map);

      expect(result.key, "express");
      expect(result.name, "Express");
      expect(result.runtimes, []);
      expect(result.entrypoint, "server.js");
      expect(result.installCommand, "npm install");
    });
  });
}
