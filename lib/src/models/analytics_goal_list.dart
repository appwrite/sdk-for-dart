part of '../../models.dart';

/// Analytics goals list
class AnalyticsGoalList implements Model {
  /// Total number of goals that matched your query.
  final int total;

  /// List of goals.
  final List<AnalyticsGoal> goals;

  AnalyticsGoalList({
    required this.total,
    required this.goals,
  });
  factory AnalyticsGoalList.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'total': 0,
      'goals': [],
      ...map,
    };

    return AnalyticsGoalList(
      total: map['total'],
      goals: List<AnalyticsGoal>.from(
        map['goals'].map((p) => AnalyticsGoal.fromMap(p)),
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "total": total,
      "goals": goals.map((p) => p.toMap()).toList(),
    };
  }
}
