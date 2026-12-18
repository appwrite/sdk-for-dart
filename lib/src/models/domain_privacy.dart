part of '../../models.dart';

/// domainPrivacy
class DomainPrivacy implements Model {
  /// Whether the registrant&#039;s contact details are hidden in WHOIS.
  final bool enabled;

  DomainPrivacy({
    required this.enabled,
  });
  factory DomainPrivacy.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'enabled': false,
      ...map,
    };

    return DomainPrivacy(
      enabled: map['enabled'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "enabled": enabled,
    };
  }
}
