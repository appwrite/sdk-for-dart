part of '../../models.dart';

/// AnalyticsMetricList
class AnalyticsMetricList implements Model {
  /// Total number of metric rows returned.
  final int total;

  /// Metric rows: one per time bucket, one per dimension value, or a single row for the flat aggregate.
  final List<AnalyticsMetric> metrics;

  /// Start of the window read, in ISO 8601. Later than requested when the range reached past the plan&#039;s data retention.
  final String startAt;

  /// End of the window read, in ISO 8601.
  final String endAt;

  AnalyticsMetricList({
    required this.total,
    required this.metrics,
    required this.startAt,
    required this.endAt,
  });
  factory AnalyticsMetricList.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'total': 0,
      'metrics': [],
      'startAt': "",
      'endAt': "",
      ...map,
    };

    return AnalyticsMetricList(
      total: map['total'],
      metrics: List<AnalyticsMetric>.from(
        map['metrics'].map((p) => AnalyticsMetric.fromMap(p)),
      ),
      startAt: map['startAt'].toString(),
      endAt: map['endAt'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "total": total,
      "metrics": metrics.map((p) => p.toMap()).toList(),
      "startAt": startAt,
      "endAt": endAt,
    };
  }
}
