import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('Sandbox', () {
    test('model', () {
      final model = Sandbox(
        $id: "5e5ea5c16897e",
        $createdAt: "2020-10-15T06:38:00.000+00:00",
        $updatedAt: "2020-10-15T06:38:00.000+00:00",
        image: "universal",
        specification: "s-1vcpu-1gb",
        status: "ready",
        url:
            "https://s-9f3c1a04b7e28d65f1024c8ba3e7d95f.sandboxes.appwrite.network",
        timeout: 300,
        idleTimeout: 900,
        storage: 48211968,
      );

      final map = model.toMap();
      final result = Sandbox.fromMap(map);

      expect(result.$id, "5e5ea5c16897e");
      expect(result.$createdAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.$updatedAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.image, "universal");
      expect(result.specification, "s-1vcpu-1gb");
      expect(result.status, "ready");
      expect(
        result.url,
        "https://s-9f3c1a04b7e28d65f1024c8ba3e7d95f.sandboxes.appwrite.network",
      );
      expect(result.timeout, 300);
      expect(result.idleTimeout, 900);
      expect(result.storage, 48211968);
    });
  });
}
