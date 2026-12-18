part of '../../models.dart';

/// Sandbox ports list
class SandboxPortList implements Model {
  /// Total number of ports that matched your query.
  final int total;

  /// List of ports.
  final List<SandboxPort> ports;

  SandboxPortList({
    required this.total,
    required this.ports,
  });
  factory SandboxPortList.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'total': 0,
      'ports': [],
      ...map,
    };

    return SandboxPortList(
      total: map['total'],
      ports: List<SandboxPort>.from(
        map['ports'].map((p) => SandboxPort.fromMap(p)),
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "total": total,
      "ports": ports.map((p) => p.toMap()).toList(),
    };
  }
}
