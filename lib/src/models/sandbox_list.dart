part of '../../models.dart';

/// Sandboxes list
class SandboxList implements Model {
  /// Total number of sandboxes that matched your query.
  final int total;

  /// List of sandboxes.
  final List<Sandbox> sandboxes;

  SandboxList({
    required this.total,
    required this.sandboxes,
  });
  factory SandboxList.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'total': 0,
      'sandboxes': [],
      ...map,
    };

    return SandboxList(
      total: map['total'],
      sandboxes: List<Sandbox>.from(
        map['sandboxes'].map((p) => Sandbox.fromMap(p)),
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "total": total,
      "sandboxes": sandboxes.map((p) => p.toMap()).toList(),
    };
  }
}
