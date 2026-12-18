import 'package:dart_appwrite/models.dart';
import 'package:dart_appwrite/enums.dart';
import 'package:test/test.dart';

void main() {
  group('SsoDomain', () {
    test('model', () {
      final model = SsoDomain(
        $id: "5e5ea5c16897e",
        $createdAt: "2020-10-15T06:38:00.000+00:00",
        $updatedAt: "2020-10-15T06:38:00.000+00:00",
        teamId: "5e5ea5c16897e",
        domain: "example.com",
        status: SsoDomainStatus.unverified,
        recordName: "_5e5ea5c15117e.example.com",
        recordValue: "team:5e5ea5c16897e",
      );

      final map = model.toMap();
      final result = SsoDomain.fromMap(map);

      expect(result.$id, "5e5ea5c16897e");
      expect(result.$createdAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.$updatedAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.teamId, "5e5ea5c16897e");
      expect(result.domain, "example.com");
      expect(result.status, SsoDomainStatus.unverified);
      expect(result.recordName, "_5e5ea5c15117e.example.com");
      expect(result.recordValue, "team:5e5ea5c16897e");
    });
  });
}
