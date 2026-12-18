part of '../../enums.dart';

enum AnalyticsGoalType {
  event(value: "event"),
  page(value: "page");

  const AnalyticsGoalType({required this.value});

  final String value;

  String toJson() => value;
}
