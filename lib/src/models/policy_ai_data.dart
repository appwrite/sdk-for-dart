part of '../../models.dart';

/// Policy AI Data
class PolicyAiData implements Model {
  /// Policy ID.
  final String $id;

  /// Whether models that may keep the data may be used.
  final bool retention;

  /// Regions models must run in. Empty when any region is allowed.
  final List<enums.AIRegion> regions;

  /// Whether models that may train on the data may be used.
  final bool training;

  PolicyAiData({
    required this.$id,
    required this.retention,
    required this.regions,
    required this.training,
  });
  factory PolicyAiData.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      'retention': true,
      'regions': [],
      'training': true,
      ...map,
    };

    return PolicyAiData(
      $id: map['\$id'].toString(),
      retention: map['retention'],
      regions: List<enums.AIRegion>.from(
        ((map['regions'] is List) ? map['regions'] : [map['regions']]).map(
          (p) => enums.AIRegion.values.firstWhere((e) => e.value == p),
        ),
      ),
      training: map['training'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "retention": retention,
      "regions": regions.map((p) => p.value).toList(),
      "training": training,
    };
  }
}
