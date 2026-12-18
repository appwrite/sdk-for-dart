part of '../../models.dart';

/// BillingPlanSupportedAddons
class BillingPlanSupportedAddons implements Model {
  /// Whether the plan supports BAA (Business Associate Agreement) addon
  final bool baa;

  /// Whether the plan supports Premium Geo DB addon (project-level)
  final bool premiumGeoDB;

  /// Whether the plan supports Premium Geo DB addon (organization-level)
  final bool premiumGeoDBOrg;

  /// Whether the plan supports the Single sign-on addon (project-level)
  final bool sso;

  /// Whether the plan supports the Single sign-on addon (organization-level)
  final bool ssoOrg;

  /// Whether the plan supports the backup and recovery addon
  final bool backup_recovery;

  /// Whether the plan supports the LDAP addon (project-level)
  final bool ldap;

  BillingPlanSupportedAddons({
    required this.baa,
    required this.premiumGeoDB,
    required this.premiumGeoDBOrg,
    required this.sso,
    required this.ssoOrg,
    required this.backup_recovery,
    required this.ldap,
  });
  factory BillingPlanSupportedAddons.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'baa': false,
      'premiumGeoDB': false,
      'premiumGeoDBOrg': false,
      'sso': false,
      'ssoOrg': false,
      'backup_recovery': false,
      'ldap': false,
      ...map,
    };

    return BillingPlanSupportedAddons(
      baa: map['baa'],
      premiumGeoDB: map['premiumGeoDB'],
      premiumGeoDBOrg: map['premiumGeoDBOrg'],
      sso: map['sso'],
      ssoOrg: map['ssoOrg'],
      backup_recovery: map['backup_recovery'],
      ldap: map['ldap'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "baa": baa,
      "premiumGeoDB": premiumGeoDB,
      "premiumGeoDBOrg": premiumGeoDBOrg,
      "sso": sso,
      "ssoOrg": ssoOrg,
      "backup_recovery": backup_recovery,
      "ldap": ldap,
    };
  }
}
