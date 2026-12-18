part of '../../models.dart';

/// AnalyticsGoal
class AnalyticsGoal implements Model {
  /// Goal ID.
  final String $id;

  /// Goal creation date in ISO 8601 format.
  final String $createdAt;

  /// Goal update date in ISO 8601 format.
  final String $updatedAt;

  /// ID of the analytics property the goal belongs to.
  final String propertyId;

  /// Goal name.
  final String name;

  /// Goal type: `event` or `page`.
  final enums.AnalyticsGoalType type;

  /// Custom event name an `event` goal completes on. Empty for a `page` goal.
  final String eventName;

  /// Path a `page` goal completes on. Empty for an `event` goal.
  final String pagePath;

  /// Custom prop filters the completing event must also match.
  final List<String> queries;

  AnalyticsGoal({
    required this.$id,
    required this.$createdAt,
    required this.$updatedAt,
    required this.propertyId,
    required this.name,
    required this.type,
    required this.eventName,
    required this.pagePath,
    required this.queries,
  });
  factory AnalyticsGoal.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      '\$createdAt': "",
      '\$updatedAt': "",
      'propertyId': "",
      'name': "",
      'type': "event",
      'eventName': "",
      'pagePath': "",
      'queries': [],
      ...map,
    };

    return AnalyticsGoal(
      $id: map['\$id'].toString(),
      $createdAt: map['\$createdAt'].toString(),
      $updatedAt: map['\$updatedAt'].toString(),
      propertyId: map['propertyId'].toString(),
      name: map['name'].toString(),
      type: enums.AnalyticsGoalType.values.firstWhere(
        (e) => e.value == map['type'],
      ),
      eventName: map['eventName'].toString(),
      pagePath: map['pagePath'].toString(),
      queries: List.from(map['queries'] ?? []),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "\$createdAt": $createdAt,
      "\$updatedAt": $updatedAt,
      "propertyId": propertyId,
      "name": name,
      "type": type.value,
      "eventName": eventName,
      "pagePath": pagePath,
      "queries": queries,
    };
  }
}
