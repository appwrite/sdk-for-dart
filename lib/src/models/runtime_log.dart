part of '../../models.dart';

/// RuntimeLog
class RuntimeLog implements Model {
  /// Log ID.
  final String $id;

  /// Resource type: functions, sites or databases.
  final String resourceType;

  /// Resource ID.
  final String resourceId;

  /// Resource internal ID.
  final String resourceInternalId;

  /// Deployment ID. Empty for databases, which have no deployments.
  final String deploymentId;

  /// Region the runtime ran in when it wrote the log.
  final String region;

  /// Log timestamp.
  final String timestamp;

  /// Log stream.
  final String stream;

  /// Log message.
  final String message;

  RuntimeLog({
    required this.$id,
    required this.resourceType,
    required this.resourceId,
    required this.resourceInternalId,
    required this.deploymentId,
    required this.region,
    required this.timestamp,
    required this.stream,
    required this.message,
  });
  factory RuntimeLog.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      'resourceType': "",
      'resourceId': "",
      'resourceInternalId': "",
      'deploymentId': "",
      'region': "",
      'timestamp': "",
      'stream': "",
      'message': "",
      ...map,
    };

    return RuntimeLog(
      $id: map['\$id'].toString(),
      resourceType: map['resourceType'].toString(),
      resourceId: map['resourceId'].toString(),
      resourceInternalId: map['resourceInternalId'].toString(),
      deploymentId: map['deploymentId'].toString(),
      region: map['region'].toString(),
      timestamp: map['timestamp'].toString(),
      stream: map['stream'].toString(),
      message: map['message'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "resourceType": resourceType,
      "resourceId": resourceId,
      "resourceInternalId": resourceInternalId,
      "deploymentId": deploymentId,
      "region": region,
      "timestamp": timestamp,
      "stream": stream,
      "message": message,
    };
  }
}
