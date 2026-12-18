import 'package:dart_appwrite/models.dart';
import 'package:dart_appwrite/enums.dart';
import 'package:test/test.dart';

void main() {
  group('AnalyticsGoalList', () {
    test('model', () {
      final model = AnalyticsGoalList(
        total: 5,
        goals: [],
      );

      final map = model.toMap();
      final result = AnalyticsGoalList.fromMap(map);

      expect(result.total, 5);
      expect(result.goals, []);
    });
  });
}
