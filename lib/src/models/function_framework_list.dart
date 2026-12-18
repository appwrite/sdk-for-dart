part of '../../models.dart';

/// Function Frameworks List
class FunctionFrameworkList implements Model {
  /// Total number of frameworks that matched your query.
  final int total;

  /// List of frameworks.
  final List<FunctionFramework> frameworks;

  FunctionFrameworkList({
    required this.total,
    required this.frameworks,
  });
  factory FunctionFrameworkList.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'total': 0,
      'frameworks': [],
      ...map,
    };

    return FunctionFrameworkList(
      total: map['total'],
      frameworks: List<FunctionFramework>.from(
        map['frameworks'].map((p) => FunctionFramework.fromMap(p)),
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "total": total,
      "frameworks": frameworks.map((p) => p.toMap()).toList(),
    };
  }
}
