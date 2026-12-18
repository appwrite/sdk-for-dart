part of '../../enums.dart';

enum QRTokenStatus {
  approved(value: "approved"),
  rejected(value: "rejected");

  const QRTokenStatus({required this.value});

  final String value;

  String toJson() => value;
}
