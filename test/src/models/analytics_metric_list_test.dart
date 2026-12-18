import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('AnalyticsMetricList', () {
    test('model', () {
      final model = AnalyticsMetricList(
        total: 30,
        metrics: [],
        startAt: "2020-10-15T06:38:00.000+00:00",
        endAt: "2020-10-15T06:38:00.000+00:00",
      );

      final map = model.toMap();
      final result = AnalyticsMetricList.fromMap(map);

      expect(result.total, 30);
      expect(result.metrics, []);
      expect(result.startAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.endAt, "2020-10-15T06:38:00.000+00:00");
    });
  });
}
