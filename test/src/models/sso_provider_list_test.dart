import 'package:dart_appwrite/models.dart';
import 'package:dart_appwrite/enums.dart';
import 'package:test/test.dart';

void main() {
  group('SsoProviderList', () {
    test('model', () {
      final model = SsoProviderList(
        total: 5,
        providers: [],
      );

      final map = model.toMap();
      final result = SsoProviderList.fromMap(map);

      expect(result.total, 5);
      expect(result.providers, []);
    });
  });
}
