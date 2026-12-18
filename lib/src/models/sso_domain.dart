part of '../../models.dart';

/// SSODomain
class SsoDomain implements Model {
  /// Domain ID.
  final String $id;

  /// Domain creation time in ISO 8601 format.
  final String $createdAt;

  /// Domain update time in ISO 8601 format.
  final String $updatedAt;

  /// ID of the team that claimed the domain.
  final String teamId;

  /// Domain, for example `example.com`.
  final String domain;

  /// Whether the TXT record proved the team owns the domain: `unverified` or `verified`.
  final enums.SsoDomainStatus status;

  /// Name of the TXT record that proves ownership of the domain.
  final String recordName;

  /// Value of the TXT record that proves ownership of the domain.
  final String recordValue;

  SsoDomain({
    required this.$id,
    required this.$createdAt,
    required this.$updatedAt,
    required this.teamId,
    required this.domain,
    required this.status,
    required this.recordName,
    required this.recordValue,
  });
  factory SsoDomain.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      '\$createdAt': "",
      '\$updatedAt': "",
      'teamId': "",
      'domain': "",
      'status': "unverified",
      'recordName': "",
      'recordValue': "",
      ...map,
    };

    return SsoDomain(
      $id: map['\$id'].toString(),
      $createdAt: map['\$createdAt'].toString(),
      $updatedAt: map['\$updatedAt'].toString(),
      teamId: map['teamId'].toString(),
      domain: map['domain'].toString(),
      status: enums.SsoDomainStatus.values.firstWhere(
        (e) => e.value == map['status'],
      ),
      recordName: map['recordName'].toString(),
      recordValue: map['recordValue'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "\$createdAt": $createdAt,
      "\$updatedAt": $updatedAt,
      "teamId": teamId,
      "domain": domain,
      "status": status.value,
      "recordName": recordName,
      "recordValue": recordValue,
    };
  }
}
