part of '../../enums.dart';

enum SsoProviderType {
  oidc(value: "oidc");

  const SsoProviderType({required this.value});

  final String value;

  String toJson() => value;
}
