part of '../../models.dart';

/// SSO providers list
class SsoProviderList implements Model {
  /// Total number of providers that matched your query.
  final int total;

  /// List of providers.
  final List<SsoProvider> providers;

  SsoProviderList({
    required this.total,
    required this.providers,
  });
  factory SsoProviderList.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'total': 0,
      'providers': [],
      ...map,
    };

    return SsoProviderList(
      total: map['total'],
      providers: List<SsoProvider>.from(
        map['providers'].map((p) => SsoProvider.fromMap(p)),
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "total": total,
      "providers": providers.map((p) => p.toMap()).toList(),
    };
  }
}
