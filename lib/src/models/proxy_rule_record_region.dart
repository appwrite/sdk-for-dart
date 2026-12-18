part of '../../models.dart';

/// RuleRecordRegion
class ProxyRuleRecordRegion implements Model {
  /// Region ID.
  final String id;

  /// Region name.
  final String name;

  /// What the region saw. Possible values are &quot;verified&quot; when it found the expected value, &quot;missing&quot; when it found no record of the type, &quot;mismatch&quot; when it found records without the expected value, or &quot;failed&quot; when its lookup failed.
  final String status;

  /// Values the region found for the record type, at most 10. Empty when it found none.
  final List<String> current;

  ProxyRuleRecordRegion({
    required this.id,
    required this.name,
    required this.status,
    required this.current,
  });
  factory ProxyRuleRecordRegion.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'id': "",
      'name': "",
      'status': "",
      'current': [],
      ...map,
    };

    return ProxyRuleRecordRegion(
      id: map['id'].toString(),
      name: map['name'].toString(),
      status: map['status'].toString(),
      current: List.from(map['current'] ?? []),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "status": status,
      "current": current,
    };
  }
}
