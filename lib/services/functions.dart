part of '../dart_appwrite.dart';

/// The Functions Service allows you view, create and manage your Cloud
/// Functions.
class Functions extends Service {
  Functions(super.client);

  /// Get a list of all the project's functions. You can use the query params to
  /// filter your results.
  Future<models.FunctionList> list({
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    final String apiPath = '/functions';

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

    return models.FunctionList.fromMap(res.data);
  }

  /// Create a new function. You can pass a list of
  /// [permissions](https://appwrite.io/docs/permissions) to allow different
  /// project users or team with access to execute the function using the client
  /// API.
  Future<models.Func> create({
    required String functionId,
    required String name,
    required enums.Runtime runtime,
    List<String>? execute,
    List<String>? events,
    String? schedule,
    int? timeout,
    bool? enabled,
    bool? logging,
    String? entrypoint,
    String? commands,
    List<enums.ProjectKeyScopes>? scopes,
    String? installationId,
    String? providerRepositoryId,
    String? providerBranch,
    bool? providerSilentMode,
    String? providerRootDirectory,
    List<String>? providerBranches,
    List<String>? providerPaths,
    String? buildSpecification,
    String? runtimeSpecification,
    int? deploymentRetention,
    int? interval,
    String? description,
    bool? providerComments,
    bool? providerDeployments,
    bool? providerStatuses,
    String? framework,
  }) async {
    final String apiPath = '/functions';

    final Map<String, dynamic> apiParams = {
      'functionId': functionId,
      'name': name,
      'runtime': runtime.value,
      if (execute != null) 'execute': execute,
      if (events != null) 'events': events,
      if (schedule != null) 'schedule': schedule,
      if (timeout != null) 'timeout': timeout,
      if (enabled != null) 'enabled': enabled,
      if (logging != null) 'logging': logging,
      if (entrypoint != null) 'entrypoint': entrypoint,
      if (commands != null) 'commands': commands,
      if (scopes != null) 'scopes': scopes?.map((e) => e.value).toList(),
      if (installationId != null) 'installationId': installationId,
      if (providerRepositoryId != null)
        'providerRepositoryId': providerRepositoryId,
      if (providerBranch != null) 'providerBranch': providerBranch,
      if (providerSilentMode != null) 'providerSilentMode': providerSilentMode,
      if (providerRootDirectory != null)
        'providerRootDirectory': providerRootDirectory,
      if (providerBranches != null) 'providerBranches': providerBranches,
      if (providerPaths != null) 'providerPaths': providerPaths,
      if (buildSpecification != null) 'buildSpecification': buildSpecification,
      if (runtimeSpecification != null)
        'runtimeSpecification': runtimeSpecification,
      if (deploymentRetention != null)
        'deploymentRetention': deploymentRetention,
      if (interval != null) 'interval': interval,
      if (description != null) 'description': description,
      if (providerComments != null) 'providerComments': providerComments,
      if (providerDeployments != null)
        'providerDeployments': providerDeployments,
      if (providerStatuses != null) 'providerStatuses': providerStatuses,
      if (framework != null) 'framework': framework,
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

    return models.Func.fromMap(res.data);
  }

  /// List the web frameworks functions can run on this server, such as Express,
  /// with the runtimes each one supports.
  Future<models.FunctionFrameworkList> listFrameworks({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/functions/frameworks';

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

    return models.FunctionFrameworkList.fromMap(res.data);
  }

  /// Get a list of all runtimes that are currently active on your instance.
  Future<models.RuntimeList> listRuntimes({
    bool? total,
    List<String>? queries,
  }) async {
    final String apiPath = '/functions/runtimes';

    final Map<String, dynamic> apiParams = {
      if (total != null) 'total': total,
      if (queries != null) 'queries': queries,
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

    return models.RuntimeList.fromMap(res.data);
  }

  /// List allowed function specifications for this instance.
  Future<models.SpecificationList> listSpecifications({
    String? type,
    bool? total,
  }) async {
    final String apiPath = '/functions/specifications';

    final Map<String, dynamic> apiParams = {
      if (type != null) 'type': type,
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

    return models.SpecificationList.fromMap(res.data);
  }

  /// Get a function by its unique ID.
  Future<models.Func> get({
    required String functionId,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath = '/functions/{functionId}'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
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

    return models.Func.fromMap(res.data);
  }

  /// Update function by its unique ID.
  Future<models.Func> update({
    required String functionId,
    required String name,
    enums.Runtime? runtime,
    List<String>? execute,
    List<String>? events,
    String? schedule,
    int? timeout,
    bool? enabled,
    bool? logging,
    String? entrypoint,
    String? commands,
    List<enums.ProjectKeyScopes>? scopes,
    String? installationId,
    String? providerRepositoryId,
    String? providerBranch,
    bool? providerSilentMode,
    String? providerRootDirectory,
    List<String>? providerBranches,
    List<String>? providerPaths,
    String? buildSpecification,
    String? runtimeSpecification,
    int? deploymentRetention,
    int? interval,
    String? description,
    bool? providerComments,
    bool? providerDeployments,
    bool? providerStatuses,
    String? framework,
    bool? emailEnabled,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath = '/functions/{functionId}'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
    );

    final Map<String, dynamic> apiParams = {
      'name': name,
      if (runtime != null) 'runtime': runtime?.value,
      if (execute != null) 'execute': execute,
      if (events != null) 'events': events,
      if (schedule != null) 'schedule': schedule,
      if (timeout != null) 'timeout': timeout,
      if (enabled != null) 'enabled': enabled,
      if (logging != null) 'logging': logging,
      if (entrypoint != null) 'entrypoint': entrypoint,
      if (commands != null) 'commands': commands,
      if (scopes != null) 'scopes': scopes?.map((e) => e.value).toList(),
      if (installationId != null) 'installationId': installationId,
      if (providerRepositoryId != null)
        'providerRepositoryId': providerRepositoryId,
      if (providerBranch != null) 'providerBranch': providerBranch,
      if (providerSilentMode != null) 'providerSilentMode': providerSilentMode,
      if (providerRootDirectory != null)
        'providerRootDirectory': providerRootDirectory,
      if (providerBranches != null) 'providerBranches': providerBranches,
      if (providerPaths != null) 'providerPaths': providerPaths,
      if (buildSpecification != null) 'buildSpecification': buildSpecification,
      if (runtimeSpecification != null)
        'runtimeSpecification': runtimeSpecification,
      if (deploymentRetention != null)
        'deploymentRetention': deploymentRetention,
      if (interval != null) 'interval': interval,
      if (description != null) 'description': description,
      if (providerComments != null) 'providerComments': providerComments,
      if (providerDeployments != null)
        'providerDeployments': providerDeployments,
      if (providerStatuses != null) 'providerStatuses': providerStatuses,
      if (framework != null) 'framework': framework,
      if (emailEnabled != null) 'emailEnabled': emailEnabled,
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

    return models.Func.fromMap(res.data);
  }

  /// Delete a function by its unique ID.
  Future delete({
    required String functionId,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath = '/functions/{functionId}'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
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

  /// Update the function active deployment. Use this endpoint to switch the code
  /// deployment that should be used when visitor opens your function.
  Future<models.Func> updateFunctionDeployment({
    required String functionId,
    required String deploymentId,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath = '/functions/{functionId}/deployment'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
    );

    final Map<String, dynamic> apiParams = {
      'deploymentId': deploymentId,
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

    return models.Func.fromMap(res.data);
  }

  /// Get a list of all the function's code deployments. You can use the query
  /// params to filter your results.
  Future<models.DeploymentList> listDeployments({
    required String functionId,
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath = '/functions/{functionId}/deployments'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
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

    return models.DeploymentList.fromMap(res.data);
  }

  /// Create a new function code deployment. Use this endpoint to upload a new
  /// version of your code function. To execute your newly uploaded code, you'll
  /// need to update the function's deployment to use your new deployment UID.
  ///
  /// This endpoint accepts a tar or tar.gz file containing your code. Make sure
  /// to include any dependencies your code has within the archive. You can learn
  /// more about code packaging in the [Appwrite Cloud Functions
  /// tutorial](https://appwrite.io/docs/functions).
  ///
  /// Use the "command" param to set the entrypoint used to execute your code.
  Future<models.Deployment> createDeployment({
    required String functionId,
    required InputFile code,
    required bool activate,
    String? entrypoint,
    String? commands,
    Function(UploadProgress)? onProgress,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath = '/functions/{functionId}/deployments'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
    );

    final Map<String, dynamic> apiParams = {
      if (entrypoint != null) 'entrypoint': entrypoint,
      if (commands != null) 'commands': commands,
      'code': code,
      'activate': activate,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'multipart/form-data',
      'accept': 'application/json',
    };

    String idParamName = '';
    final paramName = 'code';
    final res = await client.chunkedUpload(
      path: apiPath,
      params: apiParams,
      paramName: paramName,
      idParamName: idParamName,
      headers: apiHeaders,
      onProgress: onProgress,
      method: HttpMethod.post,
    );

    return models.Deployment.fromMap(res.data);
  }

  /// Create a new build for an existing function deployment. This endpoint
  /// allows you to rebuild a deployment with the updated function configuration,
  /// including its entrypoint and build commands if they have been modified. The
  /// build process will be queued and executed asynchronously. The original
  /// deployment's code will be preserved and used for the new build.
  Future<models.Deployment> createDuplicateDeployment({
    required String functionId,
    required String deploymentId,
    String? buildId,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath =
        '/functions/{functionId}/deployments/duplicate'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
    );

    final Map<String, dynamic> apiParams = {
      'deploymentId': deploymentId,
      if (buildId != null) 'buildId': buildId,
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

    return models.Deployment.fromMap(res.data);
  }

  /// Create a deployment based on a template.
  ///
  /// Use this endpoint with combination of
  /// [listTemplates](https://appwrite.io/docs/products/functions/templates) to
  /// find the template details.
  Future<models.Deployment> createTemplateDeployment({
    required String functionId,
    required String repository,
    required String owner,
    required String rootDirectory,
    required enums.TemplateReferenceType type,
    required String reference,
    bool? activate,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath =
        '/functions/{functionId}/deployments/template'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
    );

    final Map<String, dynamic> apiParams = {
      'repository': repository,
      'owner': owner,
      'rootDirectory': rootDirectory,
      'type': type.value,
      'reference': reference,
      if (activate != null) 'activate': activate,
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

    return models.Deployment.fromMap(res.data);
  }

  /// Create a deployment when a function is connected to VCS.
  ///
  /// This endpoint lets you create deployment from a branch, commit, or a tag.
  Future<models.Deployment> createVcsDeployment({
    required String functionId,
    required enums.VCSReferenceType type,
    required String reference,
    bool? activate,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath = '/functions/{functionId}/deployments/vcs'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
    );

    final Map<String, dynamic> apiParams = {
      'type': type.value,
      'reference': reference,
      if (activate != null) 'activate': activate,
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

    return models.Deployment.fromMap(res.data);
  }

  /// Get a function deployment by its unique ID.
  Future<models.Deployment> getDeployment({
    required String functionId,
    required String deploymentId,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    if (deploymentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "deploymentId"',
      );
    }

    final String apiPath = '/functions/{functionId}/deployments/{deploymentId}'
        .replaceAll(
          '{functionId}',
          _encodePath(functionId),
        )
        .replaceAll(
          '{deploymentId}',
          _encodePath(deploymentId),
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

    return models.Deployment.fromMap(res.data);
  }

  /// Delete a code deployment by its unique ID.
  Future deleteDeployment({
    required String functionId,
    required String deploymentId,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    if (deploymentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "deploymentId"',
      );
    }

    final String apiPath = '/functions/{functionId}/deployments/{deploymentId}'
        .replaceAll(
          '{functionId}',
          _encodePath(functionId),
        )
        .replaceAll(
          '{deploymentId}',
          _encodePath(deploymentId),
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

  /// Get a function deployment content by its unique ID. The endpoint response
  /// return with a 'Content-Disposition: attachment' header that tells the
  /// browser to start downloading the file to user downloads directory.
  Future<Uint8List> getDeploymentDownload({
    required String functionId,
    required String deploymentId,
    enums.DeploymentDownloadType? type,
    String? token,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    if (deploymentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "deploymentId"',
      );
    }

    final String apiPath =
        '/functions/{functionId}/deployments/{deploymentId}/download'
            .replaceAll(
              '{functionId}',
              _encodePath(functionId),
            )
            .replaceAll(
              '{deploymentId}',
              _encodePath(deploymentId),
            );

    final Map<String, dynamic> apiParams = {
      if (type != null) 'type': type?.value,
      if (token != null) 'token': token,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': '*/*',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// Cancel an ongoing function deployment build. If the build is already in
  /// progress, it will be stopped and marked as canceled. If the build hasn't
  /// started yet, it will be marked as canceled without executing. You cannot
  /// cancel builds that have already completed (status 'ready') or failed. The
  /// response includes the final build status and details.
  Future<models.Deployment> updateDeploymentStatus({
    required String functionId,
    required String deploymentId,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    if (deploymentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "deploymentId"',
      );
    }

    final String apiPath =
        '/functions/{functionId}/deployments/{deploymentId}/status'
            .replaceAll(
              '{functionId}',
              _encodePath(functionId),
            )
            .replaceAll(
              '{deploymentId}',
              _encodePath(deploymentId),
            );

    final Map<String, dynamic> apiParams = {};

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

    return models.Deployment.fromMap(res.data);
  }

  /// Get a list of all the current user function execution logs. You can use the
  /// query params to filter your results.
  Future<models.ExecutionList> listExecutions({
    required String functionId,
    List<String>? queries,
    bool? total,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath = '/functions/{functionId}/executions'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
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

    return models.ExecutionList.fromMap(res.data);
  }

  /// Trigger a function execution. The returned object will return you the
  /// current execution status. You can ping the `Get Execution` endpoint to get
  /// updates on the current execution status. Once this endpoint is called, your
  /// function execution process will start asynchronously.
  Future<models.Execution> createExecution({
    required String functionId,
    String? body,
    bool? xasync,
    String? path,
    enums.ExecutionMethod? method,
    Map? headers,
    String? scheduledAt,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath = '/functions/{functionId}/executions'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
    );

    final Map<String, dynamic> apiParams = {
      if (body != null) 'body': body,
      if (xasync != null) 'async': xasync,
      if (path != null) 'path': path,
      if (method != null) 'method': method?.value,
      if (headers != null) 'headers': headers,
      if (scheduledAt != null) 'scheduledAt': scheduledAt,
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

    return models.Execution.fromMap(res.data);
  }

  /// Get a function execution log by its unique ID.
  Future<models.Execution> getExecution({
    required String functionId,
    required String executionId,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    if (executionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "executionId"',
      );
    }

    final String apiPath = '/functions/{functionId}/executions/{executionId}'
        .replaceAll(
          '{functionId}',
          _encodePath(functionId),
        )
        .replaceAll(
          '{executionId}',
          _encodePath(executionId),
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

    return models.Execution.fromMap(res.data);
  }

  /// Delete a function execution by its unique ID.
  Future deleteExecution({
    required String functionId,
    required String executionId,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    if (executionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "executionId"',
      );
    }

    final String apiPath = '/functions/{functionId}/executions/{executionId}'
        .replaceAll(
          '{functionId}',
          _encodePath(functionId),
        )
        .replaceAll(
          '{executionId}',
          _encodePath(executionId),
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

  /// Get a list of all variables of a specific function.
  Future<models.VariableList> listVariables({
    required String functionId,
    List<String>? queries,
    bool? total,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath = '/functions/{functionId}/variables'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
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

    return models.VariableList.fromMap(res.data);
  }

  /// Create a new function environment variable. These variables can be accessed
  /// in the function at runtime as environment variables.
  Future<models.Variable> createVariable({
    required String functionId,
    required String variableId,
    required String key,
    required String value,
    bool? secret,
    String? description,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    final String apiPath = '/functions/{functionId}/variables'.replaceAll(
      '{functionId}',
      _encodePath(functionId),
    );

    final Map<String, dynamic> apiParams = {
      'variableId': variableId,
      'key': key,
      'value': value,
      if (secret != null) 'secret': secret,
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

    return models.Variable.fromMap(res.data);
  }

  /// Get a variable by its unique ID.
  Future<models.Variable> getVariable({
    required String functionId,
    required String variableId,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    if (variableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "variableId"',
      );
    }

    final String apiPath = '/functions/{functionId}/variables/{variableId}'
        .replaceAll(
          '{functionId}',
          _encodePath(functionId),
        )
        .replaceAll(
          '{variableId}',
          _encodePath(variableId),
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

    return models.Variable.fromMap(res.data);
  }

  /// Update variable by its unique ID.
  Future<models.Variable> updateVariable({
    required String functionId,
    required String variableId,
    String? key,
    String? value,
    bool? secret,
    String? description,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    if (variableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "variableId"',
      );
    }

    final String apiPath = '/functions/{functionId}/variables/{variableId}'
        .replaceAll(
          '{functionId}',
          _encodePath(functionId),
        )
        .replaceAll(
          '{variableId}',
          _encodePath(variableId),
        );

    final Map<String, dynamic> apiParams = {
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (secret != null) 'secret': secret,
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

    return models.Variable.fromMap(res.data);
  }

  /// Delete a variable by its unique ID.
  Future deleteVariable({
    required String functionId,
    required String variableId,
  }) async {
    if (functionId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "functionId"',
      );
    }

    if (variableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "variableId"',
      );
    }

    final String apiPath = '/functions/{functionId}/variables/{variableId}'
        .replaceAll(
          '{functionId}',
          _encodePath(functionId),
        )
        .replaceAll(
          '{variableId}',
          _encodePath(variableId),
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
}
