part of '../../models.dart';

/// Addon
class BillingPlanAddon implements Model {
  /// Addon seats
  final BillingPlanAddonDetails? seats;

  /// Addon projects
  final BillingPlanAddonDetails? projects;

  /// Addon synthetic checks
  final BillingPlanAddonDetails? probes;

  /// Addon on-call responders
  final BillingPlanAddonDetails? responders;

  BillingPlanAddon({
    this.seats,
    this.projects,
    this.probes,
    this.responders,
  });
  factory BillingPlanAddon.fromMap(
    Map<String, dynamic> map,
  ) {
    return BillingPlanAddon(
      seats: map['seats'] != null
          ? BillingPlanAddonDetails.fromMap(
              map['seats'],
            )
          : null,
      projects: map['projects'] != null
          ? BillingPlanAddonDetails.fromMap(
              map['projects'],
            )
          : null,
      probes: map['probes'] != null
          ? BillingPlanAddonDetails.fromMap(
              map['probes'],
            )
          : null,
      responders: map['responders'] != null
          ? BillingPlanAddonDetails.fromMap(
              map['responders'],
            )
          : null,
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "seats": seats?.toMap(),
      "projects": projects?.toMap(),
      "probes": probes?.toMap(),
      "responders": responders?.toMap(),
    };
  }
}
