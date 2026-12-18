part of '../../models.dart';

/// SSO domains list
class SsoDomainList implements Model {
  /// Total number of domains that matched your query.
  final int total;

  /// List of domains.
  final List<SsoDomain> domains;

  SsoDomainList({
    required this.total,
    required this.domains,
  });
  factory SsoDomainList.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'total': 0,
      'domains': [],
      ...map,
    };

    return SsoDomainList(
      total: map['total'],
      domains: List<SsoDomain>.from(
        map['domains'].map((p) => SsoDomain.fromMap(p)),
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "total": total,
      "domains": domains.map((p) => p.toMap()).toList(),
    };
  }
}
