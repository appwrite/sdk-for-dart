part of '../dart_appwrite.dart';

/// The Logs service allows you to read the log lines your functions and sites
/// write to stdout and stderr.
class Logs extends Service {
  Logs(super.client);

  /// List the log lines a resource wrote to stdout and stderr, newest first.
  /// Leave out resourceType and resourceId to list every resource in the
  /// project. Each row is stamped with the region that served it. Results are
  /// limited to your plan's log retention.
  Future<models.RuntimeLogList> list({
    String? resourceType,
    String? resourceId,
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/logs';

    final Map<String, dynamic> apiParams = {
      if (resourceType != null) 'resourceType': resourceType,
      if (resourceId != null) 'resourceId': resourceId,
      if (queries != null) 'queries': queries,
      if (total != null) 'total': total,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.RuntimeLogList.fromMap(res.data);
  }

  /// Get a log line by its unique ID. The log must belong to the given resource
  /// and fall within your plan's log retention.
  Future<models.RuntimeLog> get({
    required String logId,
    required String resourceType,
    required String resourceId,
  }) async {
    if (logId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "logId"',
      );
    }

    final String apiPath = '/logs/{logId}'.replaceAll(
      '{logId}',
      _encodePath(logId),
    );

    final Map<String, dynamic> apiParams = {
      'resourceType': resourceType,
      'resourceId': resourceId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.RuntimeLog.fromMap(res.data);
  }
}
