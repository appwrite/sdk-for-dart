part of '../../models.dart';

/// Sandbox processes list
class SandboxProcessList implements Model {
  /// Total number of processes that matched your query.
  final int total;

  /// List of processes.
  final List<SandboxProcess> processes;

  SandboxProcessList({
    required this.total,
    required this.processes,
  });
  factory SandboxProcessList.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'total': 0,
      'processes': [],
      ...map,
    };

    return SandboxProcessList(
      total: map['total'],
      processes: List<SandboxProcess>.from(
        map['processes'].map((p) => SandboxProcess.fromMap(p)),
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "total": total,
      "processes": processes.map((p) => p.toMap()).toList(),
    };
  }
}
