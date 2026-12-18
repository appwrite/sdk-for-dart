import 'package:dart_appwrite/models.dart';
import 'package:dart_appwrite/enums.dart';
import 'package:test/test.dart';

void main() {
  group('AnalyticsGoal', () {
    test('model', () {
      final model = AnalyticsGoal(
        $id: "5e5ea5c16897e",
        $createdAt: "2020-10-15T06:38:00.000+00:00",
        $updatedAt: "2020-10-15T06:38:00.000+00:00",
        propertyId: "5e5ea5c16897e",
        name: "Signed up",
        type: AnalyticsGoalType.event,
        eventName: "signup",
        pagePath: "/pricing",
        queries: [],
      );

      final map = model.toMap();
      final result = AnalyticsGoal.fromMap(map);

      expect(result.$id, "5e5ea5c16897e");
      expect(result.$createdAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.$updatedAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.propertyId, "5e5ea5c16897e");
      expect(result.name, "Signed up");
      expect(result.type, AnalyticsGoalType.event);
      expect(result.eventName, "signup");
      expect(result.pagePath, "/pricing");
      expect(result.queries, []);
    });
  });
}
