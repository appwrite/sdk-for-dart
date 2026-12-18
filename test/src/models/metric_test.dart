import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('Metric', () {
    test('model', () {
      final model = Metric(
        value: 1,
        date: "2020-10-15T06:38:00.000+00:00",
      );

      final map = model.toMap();
      final result = Metric.fromMap(map);

      expect(result.value, 1);
      expect(result.date, "2020-10-15T06:38:00.000+00:00");
    });
  });
}
