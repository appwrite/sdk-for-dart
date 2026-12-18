part of '../dart_appwrite.dart';

/// The TablesDB service allows you to create structured tables of columns,
/// query and filter lists of rows
class TablesDB extends Service {
  TablesDB(super.client);

  /// Get a list of all databases from the current Appwrite project. You can use
  /// the search parameter to filter your results.
  Future<models.DatabaseList> list({
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    final String apiPath = '/tablesdb';

    final Map<String, dynamic> apiParams = {
      if (queries != null) 'queries': queries,
      if (search != null) 'search': search,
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

    return models.DatabaseList.fromMap(res.data);
  }

  /// Create a new Database.
  Future<models.Database> create({
    required String databaseId,
    required String name,
    bool? enabled,
    String? description,
    String? specification,
    int? replicas,
    String? syncMode,
  }) async {
    final String apiPath = '/tablesdb';

    final Map<String, dynamic> apiParams = {
      'databaseId': databaseId,
      'name': name,
      if (enabled != null) 'enabled': enabled,
      if (description != null) 'description': description,
      if (specification != null) 'specification': specification,
      if (replicas != null) 'replicas': replicas,
      if (syncMode != null) 'syncMode': syncMode,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Database.fromMap(res.data);
  }

  /// List the dedicated database specifications available on the current plan.
  /// Each specification reports its resource limits, its own prices and overage
  /// rates, and whether it is enabled for the organization.
  Future<models.DedicatedDatabaseSpecificationList> listSpecifications() async {
    final String apiPath = '/tablesdb/specifications';

    final Map<String, dynamic> apiParams = {};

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

    return models.DedicatedDatabaseSpecificationList.fromMap(res.data);
  }

  /// List transactions across all databases.
  Future<models.TransactionList> listTransactions({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/tablesdb/transactions';

    final Map<String, dynamic> apiParams = {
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

    return models.TransactionList.fromMap(res.data);
  }

  /// Create a new transaction.
  Future<models.Transaction> createTransaction({
    int? ttl,
  }) async {
    final String apiPath = '/tablesdb/transactions';

    final Map<String, dynamic> apiParams = {
      if (ttl != null) 'ttl': ttl,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Transaction.fromMap(res.data);
  }

  /// Get a transaction by its unique ID.
  Future<models.Transaction> getTransaction({
    required String transactionId,
  }) async {
    if (transactionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "transactionId"',
      );
    }

    final String apiPath = '/tablesdb/transactions/{transactionId}'.replaceAll(
      '{transactionId}',
      _encodePath(transactionId),
    );

    final Map<String, dynamic> apiParams = {};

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

    return models.Transaction.fromMap(res.data);
  }

  /// Update a transaction, to either commit or roll back its operations.
  Future<models.Transaction> updateTransaction({
    required String transactionId,
    bool? commit,
    bool? rollback,
  }) async {
    if (transactionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "transactionId"',
      );
    }

    final String apiPath = '/tablesdb/transactions/{transactionId}'.replaceAll(
      '{transactionId}',
      _encodePath(transactionId),
    );

    final Map<String, dynamic> apiParams = {
      if (commit != null) 'commit': commit,
      if (rollback != null) 'rollback': rollback,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Transaction.fromMap(res.data);
  }

  /// Delete a transaction by its unique ID.
  Future deleteTransaction({
    required String transactionId,
  }) async {
    if (transactionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "transactionId"',
      );
    }

    final String apiPath = '/tablesdb/transactions/{transactionId}'.replaceAll(
      '{transactionId}',
      _encodePath(transactionId),
    );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.delete,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return res.data;
  }

  /// Create multiple operations in a single transaction.
  Future<models.Transaction> createOperations({
    required String transactionId,
    List<Map>? operations,
  }) async {
    if (transactionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "transactionId"',
      );
    }

    final String apiPath =
        '/tablesdb/transactions/{transactionId}/operations'.replaceAll(
      '{transactionId}',
      _encodePath(transactionId),
    );

    final Map<String, dynamic> apiParams = {
      if (operations != null) 'operations': operations,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Transaction.fromMap(res.data);
  }

  /// Get a database by its unique ID. This endpoint response returns a JSON
  /// object with the database metadata.
  Future<models.Database> get({
    required String databaseId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}'.replaceAll(
      '{databaseId}',
      _encodePath(databaseId),
    );

    final Map<String, dynamic> apiParams = {};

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

    return models.Database.fromMap(res.data);
  }

  /// Update a database by its unique ID.
  Future<models.Database> update({
    required String databaseId,
    String? name,
    bool? enabled,
    String? description,
    String? specification,
    int? replicas,
    String? syncMode,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}'.replaceAll(
      '{databaseId}',
      _encodePath(databaseId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (description != null) 'description': description,
      if (specification != null) 'specification': specification,
      if (replicas != null) 'replicas': replicas,
      if (syncMode != null) 'syncMode': syncMode,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Database.fromMap(res.data);
  }

  /// Delete a database by its unique ID. Only API keys with with databases.write
  /// scope can delete a database.
  Future delete({
    required String databaseId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}'.replaceAll(
      '{databaseId}',
      _encodePath(databaseId),
    );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.delete,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return res.data;
  }

  /// Trigger a manual failover for a dedicated database with high availability
  /// enabled. Promotes a replica to primary. The failover runs asynchronously;
  /// poll the database document for status updates. A database left
  /// mid-operation also accepts this call as a repair once nothing is driving
  /// the operation it is stuck in. Repairing a failover that did not finish, a
  /// `failed` database, a stranded upgrade or migrate, or a stranded compute
  /// resize additionally requires `targetReplicaId` to name the member to
  /// promote, because the default target may be the member that operation
  /// already promoted.
  Future<models.DedicatedDatabase> createFailover({
    required String databaseId,
    String? targetReplicaId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/failovers'.replaceAll(
      '{databaseId}',
      _encodePath(databaseId),
    );

    final Map<String, dynamic> apiParams = {
      if (targetReplicaId != null) 'targetReplicaId': targetReplicaId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.DedicatedDatabase.fromMap(res.data);
  }

  /// List the dedicated migrations for a TablesDB database. A database has at
  /// most one in-flight migration.
  Future<models.DatabaseMigrationList> listMigrations({
    required String databaseId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/migrations'.replaceAll(
      '{databaseId}',
      _encodePath(databaseId),
    );

    final Map<String, dynamic> apiParams = {};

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

    return models.DatabaseMigrationList.fromMap(res.data);
  }

  /// Start migrating a serverless TablesDB database onto a dedicated MySQL
  /// compute. Data is copied to the target while the source stays live. Reads
  /// continue throughout. Row writes are held for up to a few seconds while
  /// routing switches to the dedicated compute and are never refused; a write
  /// the switch has not absorbed within that hold proceeds and is carried across
  /// to the dedicated compute. Schema changes (tables, columns, indexes) are
  /// refused from creation until the cutover completes, and resume once the
  /// migration is `soaking`.
  Future<models.DatabaseMigration> createMigration({
    required String databaseId,
    required String specification,
    bool? autoCutover,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/migrations'.replaceAll(
      '{databaseId}',
      _encodePath(databaseId),
    );

    final Map<String, dynamic> apiParams = {
      'specification': specification,
      if (autoCutover != null) 'autoCutover': autoCutover,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.DatabaseMigration.fromMap(res.data);
  }

  /// Get a single dedicated migration for a TablesDB database by its ID.
  Future<models.DatabaseMigration> getMigration({
    required String databaseId,
    required String migrationId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (migrationId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "migrationId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/migrations/{migrationId}'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{migrationId}',
          _encodePath(migrationId),
        );

    final Map<String, dynamic> apiParams = {};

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

    return models.DatabaseMigration.fromMap(res.data);
  }

  /// Abort an in-flight TablesDB dedicated migration. Only allowed before
  /// cutover; once the migration has cut over it cannot be aborted.
  Future deleteMigration({
    required String databaseId,
    required String migrationId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (migrationId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "migrationId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/migrations/{migrationId}'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{migrationId}',
          _encodePath(migrationId),
        );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.delete,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return res.data;
  }

  /// Cut a verified TablesDB migration over to its dedicated compute. Only
  /// applies to a migration created with `autoCutover` disabled, which waits at
  /// `ready_to_cutover` until this is called. The routing flip happens shortly
  /// after this returns. Reads are unaffected; row writes are held for up to a
  /// few seconds while it lands and are never refused; a write the flip has not
  /// absorbed within that hold proceeds and is carried across to the dedicated
  /// compute. One call buys one attempt: a cutover that fails a check returns
  /// the migration to `verifying` and parks it again, so call this once more to
  /// retry.
  Future<models.DatabaseMigration> createCutover({
    required String databaseId,
    required String migrationId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (migrationId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "migrationId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/migrations/{migrationId}/cutovers'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{migrationId}',
              _encodePath(migrationId),
            );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.DatabaseMigration.fromMap(res.data);
  }

  /// List the lifecycle operations recorded for a dedicated database, newest
  /// first. Every provision, update, restore, backup and replication action is
  /// recorded here with its outcome, including an attempt that was abandoned
  /// because another worker took over the database.
  Future<models.DedicatedDatabaseOperationList> listOperations({
    required String databaseId,
    String? status,
    int? limit,
    int? offset,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/operations'.replaceAll(
      '{databaseId}',
      _encodePath(databaseId),
    );

    final Map<String, dynamic> apiParams = {
      if (status != null) 'status': status,
      if (limit != null) 'limit': limit,
      if (offset != null) 'offset': offset,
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

    return models.DedicatedDatabaseOperationList.fromMap(res.data);
  }

  /// Get high availability status for a dedicated database. Returns replica
  /// statuses, replication lag, and sync mode.
  Future<models.DedicatedDatabaseReplicas> getReplicas({
    required String databaseId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/replicas'.replaceAll(
      '{databaseId}',
      _encodePath(databaseId),
    );

    final Map<String, dynamic> apiParams = {};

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

    return models.DedicatedDatabaseReplicas.fromMap(res.data);
  }

  /// Get real-time health and status information for a dedicated database.
  /// Returns health status, readiness, uptime, connection info, replica status,
  /// and volume information.
  Future<models.DatabaseStatus> getStatus({
    required String databaseId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/status'.replaceAll(
      '{databaseId}',
      _encodePath(databaseId),
    );

    final Map<String, dynamic> apiParams = {};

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

    return models.DatabaseStatus.fromMap(res.data);
  }

  /// Get a list of all tables that belong to the provided databaseId. You can
  /// use the search parameter to filter your results.
  Future<models.TableList> listTables({
    required String databaseId,
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables'.replaceAll(
      '{databaseId}',
      _encodePath(databaseId),
    );

    final Map<String, dynamic> apiParams = {
      if (queries != null) 'queries': queries,
      if (search != null) 'search': search,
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

    return models.TableList.fromMap(res.data);
  }

  /// Create a new Table. Before using this route, you should create a new
  /// database resource using either a [server
  /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
  /// API or directly from your database console.
  Future<models.Table> createTable({
    required String databaseId,
    required String tableId,
    required String name,
    List<String>? permissions,
    bool? rowSecurity,
    bool? enabled,
    List<Map>? columns,
    List<Map>? indexes,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables'.replaceAll(
      '{databaseId}',
      _encodePath(databaseId),
    );

    final Map<String, dynamic> apiParams = {
      'tableId': tableId,
      'name': name,
      if (permissions != null) 'permissions': permissions,
      if (rowSecurity != null) 'rowSecurity': rowSecurity,
      if (enabled != null) 'enabled': enabled,
      if (columns != null) 'columns': columns,
      if (indexes != null) 'indexes': indexes,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Table.fromMap(res.data);
  }

  /// Get a table by its unique ID. This endpoint response returns a JSON object
  /// with the table metadata.
  Future<models.Table> getTable({
    required String databaseId,
    required String tableId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {};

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

    return models.Table.fromMap(res.data);
  }

  /// Update a table by its unique ID.
  Future<models.Table> updateTable({
    required String databaseId,
    required String tableId,
    String? name,
    List<String>? permissions,
    bool? rowSecurity,
    bool? enabled,
    bool? purge,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (permissions != null) 'permissions': permissions,
      if (rowSecurity != null) 'rowSecurity': rowSecurity,
      if (enabled != null) 'enabled': enabled,
      if (purge != null) 'purge': purge,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Table.fromMap(res.data);
  }

  /// Delete a table by its unique ID. Only users with write permissions have
  /// access to delete this resource.
  Future deleteTable({
    required String databaseId,
    required String tableId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.delete,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return res.data;
  }

  /// List columns in the table.
  Future<models.ColumnList> listColumns({
    required String databaseId,
    required String tableId,
    List<String>? queries,
    bool? total,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/columns'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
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

    return models.ColumnList.fromMap(res.data);
  }

  /// Create a bigint column. Optionally, minimum and maximum values can be
  /// provided.
  Future<models.ColumnBigint> createBigIntColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    int? min,
    int? max,
    int? xdefault,
    bool? array,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/bigint'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (min != null) 'min': min,
      if (max != null) 'max': max,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnBigint.fromMap(res.data);
  }

  /// Update a bigint column. Changing the `default` value will not update
  /// already existing rows.
  Future<models.ColumnBigint> updateBigIntColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required int? xdefault,
    int? min,
    int? max,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/bigint/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      if (min != null) 'min': min,
      if (max != null) 'max': max,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnBigint.fromMap(res.data);
  }

  /// Create a boolean column.
  Future<models.ColumnBoolean> createBooleanColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    bool? xdefault,
    bool? array,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/boolean'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnBoolean.fromMap(res.data);
  }

  /// Update a boolean column. Changing the `default` value will not update
  /// already existing rows.
  Future<models.ColumnBoolean> updateBooleanColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required bool? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/boolean/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnBoolean.fromMap(res.data);
  }

  /// Create a date time column according to the ISO 8601 standard.
  Future<models.ColumnDatetime> createDatetimeColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    String? xdefault,
    bool? array,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/datetime'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnDatetime.fromMap(res.data);
  }

  /// Update a date time column. Changing the `default` value will not update
  /// already existing rows.
  Future<models.ColumnDatetime> updateDatetimeColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required String? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/datetime/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnDatetime.fromMap(res.data);
  }

  /// Create an email column.
  Future<models.ColumnEmail> createEmailColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    String? xdefault,
    bool? array,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/email'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnEmail.fromMap(res.data);
  }

  /// Update an email column. Changing the `default` value will not update
  /// already existing rows.
  Future<models.ColumnEmail> updateEmailColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required String? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/email/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnEmail.fromMap(res.data);
  }

  /// Create an enumeration column. The `elements` param acts as a white-list of
  /// accepted values for this column.
  Future<models.ColumnEnum> createEnumColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required List<String> elements,
    required bool xrequired,
    String? xdefault,
    bool? array,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/enum'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'elements': elements,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnEnum.fromMap(res.data);
  }

  /// Update an enum column. Changing the `default` value will not update already
  /// existing rows.
  Future<models.ColumnEnum> updateEnumColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required List<String> elements,
    required bool xrequired,
    required String? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/enum/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'elements': elements,
      'required': xrequired,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnEnum.fromMap(res.data);
  }

  /// Create a float column. Optionally, minimum and maximum values can be
  /// provided.
  Future<models.ColumnFloat> createFloatColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    double? min,
    double? max,
    double? xdefault,
    bool? array,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/float'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (min != null) 'min': min,
      if (max != null) 'max': max,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnFloat.fromMap(res.data);
  }

  /// Update a float column. Changing the `default` value will not update already
  /// existing rows.
  Future<models.ColumnFloat> updateFloatColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required double? xdefault,
    double? min,
    double? max,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/float/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      if (min != null) 'min': min,
      if (max != null) 'max': max,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnFloat.fromMap(res.data);
  }

  /// Create an integer column. Optionally, minimum and maximum values can be
  /// provided.
  Future<models.ColumnInteger> createIntegerColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    int? min,
    int? max,
    int? xdefault,
    bool? array,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/integer'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (min != null) 'min': min,
      if (max != null) 'max': max,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnInteger.fromMap(res.data);
  }

  /// Update an integer column. Changing the `default` value will not update
  /// already existing rows.
  Future<models.ColumnInteger> updateIntegerColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required int? xdefault,
    int? min,
    int? max,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/integer/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      if (min != null) 'min': min,
      if (max != null) 'max': max,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnInteger.fromMap(res.data);
  }

  /// Create IP address column.
  Future<models.ColumnIp> createIpColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    String? xdefault,
    bool? array,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/columns/ip'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnIp.fromMap(res.data);
  }

  /// Update an ip column. Changing the `default` value will not update already
  /// existing rows.
  Future<models.ColumnIp> updateIpColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required String? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/ip/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnIp.fromMap(res.data);
  }

  /// Create a geometric line column.
  Future<models.ColumnLine> createLineColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    List<List>? xdefault,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/line'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnLine.fromMap(res.data);
  }

  /// Update a line column. Changing the `default` value will not update already
  /// existing rows.
  Future<models.ColumnLine> updateLineColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    List<List>? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/line/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnLine.fromMap(res.data);
  }

  /// Create a longtext column.
  Future<models.ColumnLongtext> createLongtextColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    String? xdefault,
    bool? array,
    bool? encrypt,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/longtext'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (encrypt != null) 'encrypt': encrypt,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnLongtext.fromMap(res.data);
  }

  /// Update a longtext column. Changing the `default` value will not update
  /// already existing rows.
  Future<models.ColumnLongtext> updateLongtextColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required String? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/longtext/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnLongtext.fromMap(res.data);
  }

  /// Create a mediumtext column.
  Future<models.ColumnMediumtext> createMediumtextColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    String? xdefault,
    bool? array,
    bool? encrypt,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/mediumtext'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (encrypt != null) 'encrypt': encrypt,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnMediumtext.fromMap(res.data);
  }

  /// Update a mediumtext column. Changing the `default` value will not update
  /// already existing rows.
  Future<models.ColumnMediumtext> updateMediumtextColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required String? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/mediumtext/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnMediumtext.fromMap(res.data);
  }

  /// Create a geometric point column.
  Future<models.ColumnPoint> createPointColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    List<double>? xdefault,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/point'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnPoint.fromMap(res.data);
  }

  /// Update a point column. Changing the `default` value will not update already
  /// existing rows.
  Future<models.ColumnPoint> updatePointColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    List<double>? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/point/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnPoint.fromMap(res.data);
  }

  /// Create a geometric polygon column.
  Future<models.ColumnPolygon> createPolygonColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    List<List>? xdefault,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/polygon'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnPolygon.fromMap(res.data);
  }

  /// Update a polygon column. Changing the `default` value will not update
  /// already existing rows.
  Future<models.ColumnPolygon> updatePolygonColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    List<List>? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/polygon/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnPolygon.fromMap(res.data);
  }

  /// Create relationship column. [Learn more about relationship
  /// columns](https://appwrite.io/docs/databases-relationships#relationship-columns).
  Future<models.ColumnRelationship> createRelationshipColumn({
    required String databaseId,
    required String tableId,
    required String relatedTableId,
    required enums.RelationshipType type,
    bool? twoWay,
    String? key,
    String? twoWayKey,
    enums.RelationMutate? onDelete,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/relationship'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'relatedTableId': relatedTableId,
      'type': type.value,
      if (twoWay != null) 'twoWay': twoWay,
      if (key != null) 'key': key,
      if (twoWayKey != null) 'twoWayKey': twoWayKey,
      if (onDelete != null) 'onDelete': onDelete?.value,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnRelationship.fromMap(res.data);
  }

  /// Update relationship column. [Learn more about relationship
  /// columns](https://appwrite.io/docs/databases-relationships#relationship-columns).
  Future<models.ColumnRelationship> updateRelationshipColumn({
    required String databaseId,
    required String tableId,
    required String key,
    enums.RelationMutate? onDelete,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/relationship/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      if (onDelete != null) 'onDelete': onDelete?.value,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnRelationship.fromMap(res.data);
  }

  /// Create a string column.
  @Deprecated(
    'This API has been deprecated since 1.9.0. Please use `TablesDB.createTextColumn` instead.',
  )
  Future<models.ColumnString> createStringColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required int size,
    required bool xrequired,
    String? xdefault,
    bool? array,
    bool? encrypt,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/string'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'size': size,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (encrypt != null) 'encrypt': encrypt,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnString.fromMap(res.data);
  }

  /// Update a string column. Changing the `default` value will not update
  /// already existing rows.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `TablesDB.updateTextColumn` instead.',
  )
  Future<models.ColumnString> updateStringColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required String? xdefault,
    int? size,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/string/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      'default': xdefault,
      if (size != null) 'size': size,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnString.fromMap(res.data);
  }

  /// Create a text column.
  Future<models.ColumnText> createTextColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    String? xdefault,
    bool? array,
    bool? encrypt,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/text'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (encrypt != null) 'encrypt': encrypt,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnText.fromMap(res.data);
  }

  /// Update a text column. Changing the `default` value will not update already
  /// existing rows.
  Future<models.ColumnText> updateTextColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required String? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/text/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnText.fromMap(res.data);
  }

  /// Create a URL column.
  Future<models.ColumnUrl> createUrlColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    String? xdefault,
    bool? array,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/columns/url'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnUrl.fromMap(res.data);
  }

  /// Update an url column. Changing the `default` value will not update already
  /// existing rows.
  Future<models.ColumnUrl> updateUrlColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required String? xdefault,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/url/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      'default': xdefault,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnUrl.fromMap(res.data);
  }

  /// Create a varchar column.
  Future<models.ColumnVarchar> createVarcharColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required int size,
    required bool xrequired,
    String? xdefault,
    bool? array,
    bool? encrypt,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/varchar'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'size': size,
      'required': xrequired,
      if (xdefault != null) 'default': xdefault,
      if (array != null) 'array': array,
      if (encrypt != null) 'encrypt': encrypt,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnVarchar.fromMap(res.data);
  }

  /// Update a varchar column. Changing the `default` value will not update
  /// already existing rows.
  Future<models.ColumnVarchar> updateVarcharColumn({
    required String databaseId,
    required String tableId,
    required String key,
    required bool xrequired,
    required String? xdefault,
    int? size,
    String? newKey,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/varchar/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
      'default': xdefault,
      if (size != null) 'size': size,
      if (newKey != null) 'newKey': newKey,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnVarchar.fromMap(res.data);
  }

  /// Get column by ID.
  Future<models.Model> getColumn({
    required String databaseId,
    required String tableId,
    required String key,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {};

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

    return () {
      if (res.data is! Map<String, dynamic>) {
        throw StateError(
          'Unable to match response to any expected response model.',
        );
      }

      final response = res.data as Map<String, dynamic>;
      if (response['type'] == "string" && response['format'] == "email") {
        return models.ColumnEmail.fromMap(response);
      }
      if (response['type'] == "string" && response['format'] == "enum") {
        return models.ColumnEnum.fromMap(response);
      }
      if (response['type'] == "string" && response['format'] == "url") {
        return models.ColumnUrl.fromMap(response);
      }
      if (response['type'] == "string" && response['format'] == "ip") {
        return models.ColumnIp.fromMap(response);
      }
      if (response['type'] == "boolean") {
        return models.ColumnBoolean.fromMap(response);
      }
      if (response['type'] == "bigint") {
        return models.ColumnBigint.fromMap(response);
      }
      if (response['type'] == "integer") {
        return models.ColumnInteger.fromMap(response);
      }
      if (response['type'] == "double") {
        return models.ColumnFloat.fromMap(response);
      }
      if (response['type'] == "datetime") {
        return models.ColumnDatetime.fromMap(response);
      }
      if (response['type'] == "relationship") {
        return models.ColumnRelationship.fromMap(response);
      }
      if (response['type'] == "point") {
        return models.ColumnPoint.fromMap(response);
      }
      if (response['type'] == "linestring") {
        return models.ColumnLine.fromMap(response);
      }
      if (response['type'] == "polygon") {
        return models.ColumnPolygon.fromMap(response);
      }
      if (response['type'] == "varchar") {
        return models.ColumnVarchar.fromMap(response);
      }
      if (response['type'] == "text") {
        return models.ColumnText.fromMap(response);
      }
      if (response['type'] == "mediumtext") {
        return models.ColumnMediumtext.fromMap(response);
      }
      if (response['type'] == "longtext") {
        return models.ColumnLongtext.fromMap(response);
      }
      if (response['type'] == "string") {
        return models.ColumnString.fromMap(response);
      }

      throw StateError(
        'Unable to match response to any expected response model.',
      );
    }();
  }

  /// Deletes a column.
  Future deleteColumn({
    required String databaseId,
    required String tableId,
    required String key,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/columns/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.delete,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return res.data;
  }

  /// List indexes on the table.
  Future<models.ColumnIndexList> listIndexes({
    required String databaseId,
    required String tableId,
    List<String>? queries,
    bool? total,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/indexes'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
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

    return models.ColumnIndexList.fromMap(res.data);
  }

  /// Creates an index on the columns listed. Your index should include all the
  /// columns you will query in a single request.
  /// Type can be `key`, `fulltext`, `unique`, `spatial`, or `trigram`. `trigram`
  /// is only available on PostgreSQL and lets `contains`, `startsWith`, and
  /// `endsWith` queries on string columns use an index.
  /// Relationship columns can be indexed only on the side that stores the
  /// related ID on this table: either side of a one-to-one, the parent side of a
  /// many-to-one, or the child side of a one-to-many. Many-to-many
  /// relationships, the parent side of a one-to-many, and the child side of a
  /// many-to-one store nothing on this table and cannot be indexed.
  Future<models.ColumnIndex> createIndex({
    required String databaseId,
    required String tableId,
    required String key,
    required enums.TablesDBIndexType type,
    required List<String> columns,
    List<enums.OrderBy>? orders,
    List<int>? lengths,
    String? description,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/indexes'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
      'key': key,
      'type': type.value,
      'columns': columns,
      if (orders != null) 'orders': orders?.map((e) => e.value).toList(),
      if (lengths != null) 'lengths': lengths,
      if (description != null) 'description': description,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.ColumnIndex.fromMap(res.data);
  }

  /// Get index by ID.
  Future<models.ColumnIndex> getIndex({
    required String databaseId,
    required String tableId,
    required String key,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/indexes/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {};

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

    return models.ColumnIndex.fromMap(res.data);
  }

  /// Delete an index.
  Future deleteIndex({
    required String databaseId,
    required String tableId,
    required String key,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (key.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "key"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/indexes/{key}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{key}',
              _encodePath(key),
            );

    final Map<String, dynamic> apiParams = {};

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.delete,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return res.data;
  }

  /// Get a list of all the user's rows in a given table. You can use the query
  /// params to filter your results.
  ///
  /// Rows returned by aggregate, groupBy or distinct queries hold only the
  /// columns they select, group or aggregate, typed as a row types them, with a
  /// joined column named by its join alias (`alias.column`). The response omits
  /// their `$id`, `$sequence`, `$createdAt`, `$updatedAt`, `$permissions`,
  /// `$databaseId` and `$tableId` unless they select or group it, and those of a
  /// right or full join row that no row of this table matched. SDK row models
  /// fill omitted system columns with empty values.
  Future<models.RowList> listRows({
    required String databaseId,
    required String tableId,
    List<String>? queries,
    String? transactionId,
    bool? total,
    int? ttl,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/rows'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
      if (queries != null) 'queries': queries,
      if (transactionId != null) 'transactionId': transactionId,
      if (total != null) 'total': total,
      if (ttl != null) 'ttl': ttl,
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

    return models.RowList.fromMap(res.data);
  }

  /// Create a new Row. Before using this route, you should create a new table
  /// resource using either a [server
  /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
  /// API or directly from your database console.
  Future<models.Row> createRow({
    required String databaseId,
    required String tableId,
    required String rowId,
    required Map data,
    List<String>? permissions,
    String? transactionId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/rows'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
      'rowId': rowId,
      'data': data,
      if (permissions != null) 'permissions': permissions,
      if (transactionId != null) 'transactionId': transactionId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Row.fromMap(res.data);
  }

  /// Create new Rows. Before using this route, you should create a new table
  /// resource using either a [server
  /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
  /// API or directly from your database console.
  Future<models.RowList> createRows({
    required String databaseId,
    required String tableId,
    required List<Map> rows,
    String? transactionId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/rows'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
      'rows': rows,
      if (transactionId != null) 'transactionId': transactionId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.RowList.fromMap(res.data);
  }

  /// Create or update Rows. Before using this route, you should create a new
  /// table resource using either a [server
  /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
  /// API or directly from your database console.
  Future<models.RowList> upsertRows({
    required String databaseId,
    required String tableId,
    required List<Map> rows,
    String? transactionId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/rows'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
      'rows': rows,
      if (transactionId != null) 'transactionId': transactionId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.RowList.fromMap(res.data);
  }

  /// Update all rows that match your queries, if no queries are submitted then
  /// all rows are updated. You can pass only specific fields to be updated.
  Future<models.RowList> updateRows({
    required String databaseId,
    required String tableId,
    Map? data,
    List<String>? queries,
    String? transactionId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/rows'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
      if (data != null) 'data': data,
      if (queries != null) 'queries': queries,
      if (transactionId != null) 'transactionId': transactionId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.RowList.fromMap(res.data);
  }

  /// Bulk delete rows using queries, if no queries are passed then all rows are
  /// deleted.
  Future<models.RowList> deleteRows({
    required String databaseId,
    required String tableId,
    List<String>? queries,
    String? transactionId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/rows'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
      if (queries != null) 'queries': queries,
      if (transactionId != null) 'transactionId': transactionId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.delete,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.RowList.fromMap(res.data);
  }

  /// Get a list of all the user's rows in a given table using a POST request.
  /// This behaves identically to the list rows endpoint but accepts the queries
  /// in the request body, allowing much larger `queries` arrays than can fit in
  /// a URL query string.
  Future<models.RowList> createQuery({
    required String databaseId,
    required String tableId,
    List<String>? queries,
    String? transactionId,
    bool? total,
    int? ttl,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    final String apiPath = '/tablesdb/{databaseId}/tables/{tableId}/rows/query'
        .replaceAll(
          '{databaseId}',
          _encodePath(databaseId),
        )
        .replaceAll(
          '{tableId}',
          _encodePath(tableId),
        );

    final Map<String, dynamic> apiParams = {
      if (queries != null) 'queries': queries,
      if (transactionId != null) 'transactionId': transactionId,
      if (total != null) 'total': total,
      if (ttl != null) 'ttl': ttl,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.RowList.fromMap(res.data);
  }

  /// Get a row by its unique ID. This endpoint response returns a JSON object
  /// with the row data.
  Future<models.Row> getRow({
    required String databaseId,
    required String tableId,
    required String rowId,
    List<String>? queries,
    String? transactionId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (rowId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "rowId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{rowId}',
              _encodePath(rowId),
            );

    final Map<String, dynamic> apiParams = {
      if (queries != null) 'queries': queries,
      if (transactionId != null) 'transactionId': transactionId,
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

    return models.Row.fromMap(res.data);
  }

  /// Create or update a Row. Before using this route, you should create a new
  /// table resource using either a [server
  /// integration](https://appwrite.io/docs/references/cloud/server-dart/tablesDB#createTable)
  /// API or directly from your database console.
  Future<models.Row> upsertRow({
    required String databaseId,
    required String tableId,
    required String rowId,
    Map? data,
    List<String>? permissions,
    String? transactionId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (rowId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "rowId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{rowId}',
              _encodePath(rowId),
            );

    final Map<String, dynamic> apiParams = {
      if (data != null) 'data': data,
      if (permissions != null) 'permissions': permissions,
      if (transactionId != null) 'transactionId': transactionId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Row.fromMap(res.data);
  }

  /// Update a row by its unique ID. Using the patch method you can pass only
  /// specific fields that will get updated.
  Future<models.Row> updateRow({
    required String databaseId,
    required String tableId,
    required String rowId,
    Map? data,
    List<String>? permissions,
    String? transactionId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (rowId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "rowId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{rowId}',
              _encodePath(rowId),
            );

    final Map<String, dynamic> apiParams = {
      if (data != null) 'data': data,
      if (permissions != null) 'permissions': permissions,
      if (transactionId != null) 'transactionId': transactionId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Row.fromMap(res.data);
  }

  /// Delete a row by its unique ID.
  Future deleteRow({
    required String databaseId,
    required String tableId,
    required String rowId,
    String? transactionId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (rowId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "rowId"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{rowId}',
              _encodePath(rowId),
            );

    final Map<String, dynamic> apiParams = {
      if (transactionId != null) 'transactionId': transactionId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.delete,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return res.data;
  }

  /// Decrement a specific column of a row by a given value.
  Future<models.Row> decrementRowColumn({
    required String databaseId,
    required String tableId,
    required String rowId,
    required String column,
    double? value,
    double? min,
    String? transactionId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (rowId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "rowId"',
      );
    }

    if (column.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "column"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}/{column}/decrement'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{rowId}',
              _encodePath(rowId),
            )
            .replaceAll(
              '{column}',
              _encodePath(column),
            );

    final Map<String, dynamic> apiParams = {
      if (value != null) 'value': value,
      if (min != null) 'min': min,
      if (transactionId != null) 'transactionId': transactionId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Row.fromMap(res.data);
  }

  /// Increment a specific column of a row by a given value.
  Future<models.Row> incrementRowColumn({
    required String databaseId,
    required String tableId,
    required String rowId,
    required String column,
    double? value,
    double? max,
    String? transactionId,
  }) async {
    if (databaseId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "databaseId"',
      );
    }

    if (tableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "tableId"',
      );
    }

    if (rowId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "rowId"',
      );
    }

    if (column.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "column"',
      );
    }

    final String apiPath =
        '/tablesdb/{databaseId}/tables/{tableId}/rows/{rowId}/{column}/increment'
            .replaceAll(
              '{databaseId}',
              _encodePath(databaseId),
            )
            .replaceAll(
              '{tableId}',
              _encodePath(tableId),
            )
            .replaceAll(
              '{rowId}',
              _encodePath(rowId),
            )
            .replaceAll(
              '{column}',
              _encodePath(column),
            );

    final Map<String, dynamic> apiParams = {
      if (value != null) 'value': value,
      if (max != null) 'max': max,
      if (transactionId != null) 'transactionId': transactionId,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'application/json',
      'accept': 'application/json',
    };

    final res = await client.call(
      HttpMethod.patch,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Row.fromMap(res.data);
  }
}
