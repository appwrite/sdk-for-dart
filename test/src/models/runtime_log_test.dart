import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('RuntimeLog', () {
    test('model', () {
      final model = RuntimeLog(
        $id: "5e5ea5c16897e",
        resourceType: "functions",
        resourceId: "610fc2f985ee0",
        resourceInternalId: "42",
        deploymentId: "610fc2f985ee0",
        region: "fra",
        timestamp: "2020-10-15T06:38:00.000+00:00",
        stream: "stdout",
        message: "Listening on port 3000",
      );

      final map = model.toMap();
      final result = RuntimeLog.fromMap(map);

      expect(result.$id, "5e5ea5c16897e");
      expect(result.resourceType, "functions");
      expect(result.resourceId, "610fc2f985ee0");
      expect(result.resourceInternalId, "42");
      expect(result.deploymentId, "610fc2f985ee0");
      expect(result.region, "fra");
      expect(result.timestamp, "2020-10-15T06:38:00.000+00:00");
      expect(result.stream, "stdout");
      expect(result.message, "Listening on port 3000");
    });
  });
}
