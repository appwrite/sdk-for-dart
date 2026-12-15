part of '../../models.dart';

/// Runtime log list
class RuntimeLogList implements Model {
  /// Total number of logs that matched your query.
  final int total;

  /// List of logs.
  final List<RuntimeLog> logs;

  RuntimeLogList({
    required this.total,
    required this.logs,
  });
  factory RuntimeLogList.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'total': 0,
      'logs': [],
      ...map,
    };

    return RuntimeLogList(
      total: map['total'],
      logs: List<RuntimeLog>.from(
        map['logs'].map((p) => RuntimeLog.fromMap(p)),
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "total": total,
      "logs": logs.map((p) => p.toMap()).toList(),
    };
  }
}
