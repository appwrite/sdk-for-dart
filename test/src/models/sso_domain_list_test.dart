import 'package:dart_appwrite/models.dart';
import 'package:dart_appwrite/enums.dart';
import 'package:test/test.dart';

void main() {
  group('SsoDomainList', () {
    test('model', () {
      final model = SsoDomainList(
        total: 5,
        domains: [],
      );

      final map = model.toMap();
      final result = SsoDomainList.fromMap(map);

      expect(result.total, 5);
      expect(result.domains, []);
    });
  });
}
