part of '../../models.dart';

/// RuleRecord
class ProxyRuleRecord implements Model {
  /// Record check ID.
  final String $id;

  /// Record check creation date in ISO 8601 format. The date the record type was first checked for the rule.
  final String $createdAt;

  /// Record check update date in ISO 8601 format. The date DNS was last checked for this record.
  final String $updatedAt;

  /// DNS record type. Possible values are &quot;CNAME&quot;, &quot;A&quot;, &quot;AAAA&quot;, &quot;CAA&quot;, or &quot;TXT&quot;. A TXT record is the domain&#039;s ownership proof: it lives at `_appwrite.&lt;name&gt;` and holds the ID of the project the domain belongs to.
  final String type;

  /// Hostname the record was looked up for. A CAA record that blocks the certificate names the parent it was found on. A TXT record names the domain, and is looked up at `_appwrite.&lt;name&gt;`.
  final String name;

  /// Value the record is expected to have.
  final String expected;

  /// Values DNS returned for the record type when last checked, at most 10. Empty when none were found.
  final List<String> current;

  /// What each region saw, when the record was checked from several. A record some regions see and others do not yet is still propagating. Empty when it was checked from one region only.
  final List<ProxyRuleRecordRegion>? regions;

  /// Check status. Possible values are &quot;verified&quot; when the expected value was found, &quot;missing&quot; when no record of the type exists yet, &quot;mismatch&quot; when records exist but none has the expected value, &quot;misplaced&quot; when no record exists but one was found at the domain followed by its zone, as DNS providers do when the full domain is entered as the host, or &quot;failed&quot; when the lookup itself failed.
  final String status;

  /// Why the check did not pass. Empty when verified.
  final String message;

  /// Whether the record must be verified on its own. Records that are not required are alternatives: the domain passes when any one of them is verified.
  final bool xrequired;

  ProxyRuleRecord({
    required this.$id,
    required this.$createdAt,
    required this.$updatedAt,
    required this.type,
    required this.name,
    required this.expected,
    required this.current,
    this.regions,
    required this.status,
    required this.message,
    required this.xrequired,
  });
  factory ProxyRuleRecord.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      '\$createdAt': "",
      '\$updatedAt': "",
      'type': "",
      'name': "",
      'expected': "",
      'current': [],
      'status': "",
      'message': "",
      'required': false,
      ...map,
    };

    return ProxyRuleRecord(
      $id: map['\$id'].toString(),
      $createdAt: map['\$createdAt'].toString(),
      $updatedAt: map['\$updatedAt'].toString(),
      type: map['type'].toString(),
      name: map['name'].toString(),
      expected: map['expected'].toString(),
      current: List.from(map['current'] ?? []),
      regions: map['regions'] != null
          ? List<ProxyRuleRecordRegion>.from(
              map['regions'].map((p) => ProxyRuleRecordRegion.fromMap(p)),
            )
          : null,
      status: map['status'].toString(),
      message: map['message'].toString(),
      xrequired: map['required'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "\$createdAt": $createdAt,
      "\$updatedAt": $updatedAt,
      "type": type,
      "name": name,
      "expected": expected,
      "current": current,
      "regions": regions?.map((p) => p.toMap()).toList(),
      "status": status,
      "message": message,
      "required": xrequired,
    };
  }
}
