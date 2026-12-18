import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('DomainPrivacy', () {
    test('model', () {
      final model = DomainPrivacy(
        enabled: true,
      );

      final map = model.toMap();
      final result = DomainPrivacy.fromMap(map);

      expect(result.enabled, true);
    });
  });
}
