part of '../../enums.dart';

enum SsoDomainStatus {
  unverified(value: "unverified"),
  verified(value: "verified");

  const SsoDomainStatus({required this.value});

  final String value;

  String toJson() => value;
}
