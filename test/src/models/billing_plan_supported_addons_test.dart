import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('BillingPlanSupportedAddons', () {
    test('model', () {
      final model = BillingPlanSupportedAddons(
        baa: true,
        premiumGeoDB: true,
        premiumGeoDBOrg: true,
        sso: true,
        ssoOrg: true,
        backup_recovery: true,
        ldap: true,
      );

      final map = model.toMap();
      final result = BillingPlanSupportedAddons.fromMap(map);

      expect(result.baa, true);
      expect(result.premiumGeoDB, true);
      expect(result.premiumGeoDBOrg, true);
      expect(result.sso, true);
      expect(result.ssoOrg, true);
      expect(result.backup_recovery, true);
      expect(result.ldap, true);
    });
  });
}
