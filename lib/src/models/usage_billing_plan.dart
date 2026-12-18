part of '../../models.dart';

/// usageBillingPlan
class UsageBillingPlan implements Model {
  /// Bandwidth additional resources
  final AdditionalResource? bandwidth;

  /// Executions additional resources
  final AdditionalResource? executions;

  /// Member additional resources
  final AdditionalResource? member;

  /// Realtime additional resources
  final AdditionalResource? realtime;

  /// Realtime messages additional resources
  final AdditionalResource? realtimeMessages;

  /// Realtime bandwidth additional resources
  final AdditionalResource? realtimeBandwidth;

  /// Storage additional resources
  final AdditionalResource? storage;

  /// User additional resources
  final AdditionalResource? users;

  /// GBHour additional resources
  final AdditionalResource? GBHours;

  /// Image transformation additional resources
  final AdditionalResource? imageTransformations;

  /// Credits additional resources
  final AdditionalResource? credits;

  /// Analytics event additional resources
  final AdditionalResource? analyticsEvents;

  /// Review credit additional resources
  final AdditionalResource? reviewCredits;

  /// Generated screenshot additional resources
  final AdditionalResource? screenshotsGenerated;

  /// Database write additional resources
  final AdditionalResource? databasesWrites;

  /// Database read additional resources
  final AdditionalResource? databasesReads;

  /// Nomic text embedding token additional resources
  final AdditionalResource? embeddingsNomicTokens;

  /// MiniLM text embedding token additional resources
  final AdditionalResource? embeddingsMinilmTokens;

  /// Dedicated database storage additional resources
  final AdditionalResource? dedicatedDbStorage;

  /// Dedicated database bandwidth additional resources
  final AdditionalResource? dedicatedDbBandwidth;

  /// Dedicated database replica additional resources
  final AdditionalResource? dedicatedDbReplica;

  /// Dedicated database cross-region replica additional resources
  final AdditionalResource? dedicatedDbCrossRegionReplica;

  /// Dedicated database point-in-time recovery additional resources
  final AdditionalResource? dedicatedDbPitr;

  /// Dedicated database extension additional resources
  final AdditionalResource? dedicatedDbExtensions;

  UsageBillingPlan({
    this.bandwidth,
    this.executions,
    this.member,
    this.realtime,
    this.realtimeMessages,
    this.realtimeBandwidth,
    this.storage,
    this.users,
    this.GBHours,
    this.imageTransformations,
    this.credits,
    this.analyticsEvents,
    this.reviewCredits,
    this.screenshotsGenerated,
    this.databasesWrites,
    this.databasesReads,
    this.embeddingsNomicTokens,
    this.embeddingsMinilmTokens,
    this.dedicatedDbStorage,
    this.dedicatedDbBandwidth,
    this.dedicatedDbReplica,
    this.dedicatedDbCrossRegionReplica,
    this.dedicatedDbPitr,
    this.dedicatedDbExtensions,
  });
  factory UsageBillingPlan.fromMap(
    Map<String, dynamic> map,
  ) {
    return UsageBillingPlan(
      bandwidth: map['bandwidth'] != null
          ? AdditionalResource.fromMap(
              map['bandwidth'],
            )
          : null,
      executions: map['executions'] != null
          ? AdditionalResource.fromMap(
              map['executions'],
            )
          : null,
      member: map['member'] != null
          ? AdditionalResource.fromMap(
              map['member'],
            )
          : null,
      realtime: map['realtime'] != null
          ? AdditionalResource.fromMap(
              map['realtime'],
            )
          : null,
      realtimeMessages: map['realtimeMessages'] != null
          ? AdditionalResource.fromMap(
              map['realtimeMessages'],
            )
          : null,
      realtimeBandwidth: map['realtimeBandwidth'] != null
          ? AdditionalResource.fromMap(
              map['realtimeBandwidth'],
            )
          : null,
      storage: map['storage'] != null
          ? AdditionalResource.fromMap(
              map['storage'],
            )
          : null,
      users: map['users'] != null
          ? AdditionalResource.fromMap(
              map['users'],
            )
          : null,
      GBHours: map['GBHours'] != null
          ? AdditionalResource.fromMap(
              map['GBHours'],
            )
          : null,
      imageTransformations: map['imageTransformations'] != null
          ? AdditionalResource.fromMap(
              map['imageTransformations'],
            )
          : null,
      credits: map['credits'] != null
          ? AdditionalResource.fromMap(
              map['credits'],
            )
          : null,
      analyticsEvents: map['analyticsEvents'] != null
          ? AdditionalResource.fromMap(
              map['analyticsEvents'],
            )
          : null,
      reviewCredits: map['reviewCredits'] != null
          ? AdditionalResource.fromMap(
              map['reviewCredits'],
            )
          : null,
      screenshotsGenerated: map['screenshotsGenerated'] != null
          ? AdditionalResource.fromMap(
              map['screenshotsGenerated'],
            )
          : null,
      databasesWrites: map['databasesWrites'] != null
          ? AdditionalResource.fromMap(
              map['databasesWrites'],
            )
          : null,
      databasesReads: map['databasesReads'] != null
          ? AdditionalResource.fromMap(
              map['databasesReads'],
            )
          : null,
      embeddingsNomicTokens: map['embeddingsNomicTokens'] != null
          ? AdditionalResource.fromMap(
              map['embeddingsNomicTokens'],
            )
          : null,
      embeddingsMinilmTokens: map['embeddingsMinilmTokens'] != null
          ? AdditionalResource.fromMap(
              map['embeddingsMinilmTokens'],
            )
          : null,
      dedicatedDbStorage: map['dedicatedDbStorage'] != null
          ? AdditionalResource.fromMap(
              map['dedicatedDbStorage'],
            )
          : null,
      dedicatedDbBandwidth: map['dedicatedDbBandwidth'] != null
          ? AdditionalResource.fromMap(
              map['dedicatedDbBandwidth'],
            )
          : null,
      dedicatedDbReplica: map['dedicatedDbReplica'] != null
          ? AdditionalResource.fromMap(
              map['dedicatedDbReplica'],
            )
          : null,
      dedicatedDbCrossRegionReplica: map['dedicatedDbCrossRegionReplica'] != null
          ? AdditionalResource.fromMap(
              map['dedicatedDbCrossRegionReplica'],
            )
          : null,
      dedicatedDbPitr: map['dedicatedDbPitr'] != null
          ? AdditionalResource.fromMap(
              map['dedicatedDbPitr'],
            )
          : null,
      dedicatedDbExtensions: map['dedicatedDbExtensions'] != null
          ? AdditionalResource.fromMap(
              map['dedicatedDbExtensions'],
            )
          : null,
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "bandwidth": bandwidth?.toMap(),
      "executions": executions?.toMap(),
      "member": member?.toMap(),
      "realtime": realtime?.toMap(),
      "realtimeMessages": realtimeMessages?.toMap(),
      "realtimeBandwidth": realtimeBandwidth?.toMap(),
      "storage": storage?.toMap(),
      "users": users?.toMap(),
      "GBHours": GBHours?.toMap(),
      "imageTransformations": imageTransformations?.toMap(),
      "credits": credits?.toMap(),
      "analyticsEvents": analyticsEvents?.toMap(),
      "reviewCredits": reviewCredits?.toMap(),
      "screenshotsGenerated": screenshotsGenerated?.toMap(),
      "databasesWrites": databasesWrites?.toMap(),
      "databasesReads": databasesReads?.toMap(),
      "embeddingsNomicTokens": embeddingsNomicTokens?.toMap(),
      "embeddingsMinilmTokens": embeddingsMinilmTokens?.toMap(),
      "dedicatedDbStorage": dedicatedDbStorage?.toMap(),
      "dedicatedDbBandwidth": dedicatedDbBandwidth?.toMap(),
      "dedicatedDbReplica": dedicatedDbReplica?.toMap(),
      "dedicatedDbCrossRegionReplica": dedicatedDbCrossRegionReplica?.toMap(),
      "dedicatedDbPitr": dedicatedDbPitr?.toMap(),
      "dedicatedDbExtensions": dedicatedDbExtensions?.toMap(),
    };
  }
}
