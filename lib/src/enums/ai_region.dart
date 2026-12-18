part of '../../enums.dart';

enum AIRegion {
  eu(value: "eu"),
  us(value: "us"),
  uk(value: "uk"),
  ca(value: "ca"),
  au(value: "au"),
  jp(value: "jp"),
  sg(value: "sg"),
  xin(value: "in");

  const AIRegion({required this.value});

  final String value;

  String toJson() => value;
}
