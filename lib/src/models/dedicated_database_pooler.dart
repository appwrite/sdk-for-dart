part of '../../models.dart';

/// PoolerConfig
class DedicatedDatabasePooler implements Model {
  /// Whether connection pooling is enabled.
  final bool enabled;

  /// Connection pool mode. Possible values: transaction (releases connections back to pool after each transaction), session (holds connections for the entire client session).
  final String mode;

  /// Client-connection ceiling the pooler accepts. Enforced on MySQL and MariaDB; on PostgreSQL the pooler has no client cap, so this reports the database&#039;s advertised networkMaxConnections and cannot be set here.
  final int maxConnections;

  /// Default pool size per user.
  final int defaultPoolSize;

  /// Pooler listening port.
  final int port;

  /// Whether SELECTs are routed to HA replicas while writes and locked reads stay on the primary. Active only when HA is enabled.
  final bool readWriteSplitting;

  DedicatedDatabasePooler({
    required this.enabled,
    required this.mode,
    required this.maxConnections,
    required this.defaultPoolSize,
    required this.port,
    required this.readWriteSplitting,
  });
  factory DedicatedDatabasePooler.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'enabled': false,
      'mode': "transaction",
      'maxConnections': 100,
      'defaultPoolSize': 20,
      'port': 6432,
      'readWriteSplitting': false,
      ...map,
    };

    return DedicatedDatabasePooler(
      enabled: map['enabled'],
      mode: map['mode'].toString(),
      maxConnections: map['maxConnections'],
      defaultPoolSize: map['defaultPoolSize'],
      port: map['port'],
      readWriteSplitting: map['readWriteSplitting'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "enabled": enabled,
      "mode": mode,
      "maxConnections": maxConnections,
      "defaultPoolSize": defaultPoolSize,
      "port": port,
      "readWriteSplitting": readWriteSplitting,
    };
  }
}
