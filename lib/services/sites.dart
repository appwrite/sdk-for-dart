part of '../dart_appwrite.dart';

/// The Sites Service allows you view, create and manage your web applications.
class Sites extends Service {
  Sites(super.client);

  /// Get a list of all the project's sites. You can use the query params to
  /// filter your results.
  Future<models.SiteList> list({
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    final String apiPath = '/sites';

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

    return models.SiteList.fromMap(res.data);
  }

  /// Create a new site.
  Future<models.Site> create({
    required String siteId,
    required String name,
    required enums.Framework framework,
    required enums.BuildRuntime buildRuntime,
    bool? enabled,
    bool? logging,
    int? timeout,
    String? installCommand,
    String? buildCommand,
    String? startCommand,
    String? outputDirectory,
    enums.Adapter? adapter,
    String? installationId,
    String? fallbackFile,
    String? providerRepositoryId,
    String? providerBranch,
    bool? providerSilentMode,
    String? providerRootDirectory,
    List<String>? providerBranches,
    List<String>? providerPaths,
    String? buildSpecification,
    String? runtimeSpecification,
    int? deploymentRetention,
    List<enums.ProjectKeyScopes>? scopes,
    String? description,
    bool? providerComments,
    bool? providerDeployments,
    bool? providerStatuses,
  }) async {
    final String apiPath = '/sites';

    final Map<String, dynamic> apiParams = {
      'siteId': siteId,
      'name': name,
      'framework': framework.value,
      if (enabled != null) 'enabled': enabled,
      if (logging != null) 'logging': logging,
      if (timeout != null) 'timeout': timeout,
      if (installCommand != null) 'installCommand': installCommand,
      if (buildCommand != null) 'buildCommand': buildCommand,
      if (startCommand != null) 'startCommand': startCommand,
      if (outputDirectory != null) 'outputDirectory': outputDirectory,
      'buildRuntime': buildRuntime.value,
      if (adapter != null) 'adapter': adapter?.value,
      if (installationId != null) 'installationId': installationId,
      if (fallbackFile != null) 'fallbackFile': fallbackFile,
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
      if (scopes != null) 'scopes': scopes?.map((e) => e.value).toList(),
      if (description != null) 'description': description,
      if (providerComments != null) 'providerComments': providerComments,
      if (providerDeployments != null)
        'providerDeployments': providerDeployments,
      if (providerStatuses != null) 'providerStatuses': providerStatuses,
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

    return models.Site.fromMap(res.data);
  }

  /// Get a list of all frameworks that are currently available on the server
  /// instance.
  Future<models.FrameworkList> listFrameworks({
    bool? total,
    List<String>? queries,
  }) async {
    final String apiPath = '/sites/frameworks';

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

    return models.FrameworkList.fromMap(res.data);
  }

  /// List allowed site specifications for this instance.
  Future<models.SpecificationList> listSpecifications({
    String? type,
    bool? total,
  }) async {
    final String apiPath = '/sites/specifications';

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

  /// Get a site by its unique ID.
  Future<models.Site> get({
    required String siteId,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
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

    return models.Site.fromMap(res.data);
  }

  /// Update site by its unique ID.
  Future<models.Site> update({
    required String siteId,
    required String name,
    required enums.Framework framework,
    bool? enabled,
    bool? logging,
    int? timeout,
    String? installCommand,
    String? buildCommand,
    String? startCommand,
    String? outputDirectory,
    enums.BuildRuntime? buildRuntime,
    enums.Adapter? adapter,
    String? fallbackFile,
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
    List<enums.ProjectKeyScopes>? scopes,
    String? description,
    bool? providerComments,
    bool? providerDeployments,
    bool? providerStatuses,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
    );

    final Map<String, dynamic> apiParams = {
      'name': name,
      'framework': framework.value,
      if (enabled != null) 'enabled': enabled,
      if (logging != null) 'logging': logging,
      if (timeout != null) 'timeout': timeout,
      if (installCommand != null) 'installCommand': installCommand,
      if (buildCommand != null) 'buildCommand': buildCommand,
      if (startCommand != null) 'startCommand': startCommand,
      if (outputDirectory != null) 'outputDirectory': outputDirectory,
      if (buildRuntime != null) 'buildRuntime': buildRuntime?.value,
      if (adapter != null) 'adapter': adapter?.value,
      if (fallbackFile != null) 'fallbackFile': fallbackFile,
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
      if (scopes != null) 'scopes': scopes?.map((e) => e.value).toList(),
      if (description != null) 'description': description,
      if (providerComments != null) 'providerComments': providerComments,
      if (providerDeployments != null)
        'providerDeployments': providerDeployments,
      if (providerStatuses != null) 'providerStatuses': providerStatuses,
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

    return models.Site.fromMap(res.data);
  }

  /// Delete a site by its unique ID.
  Future delete({
    required String siteId,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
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

  /// Turn analytics on or off for a site. Turning it on links an analytics
  /// property named after the site, creating one on first use, and injects the
  /// tracker into pages served on the site's production domains. Turning it on
  /// also needs the `analytics.write` scope. Turning it off stops the injection
  /// and keeps the property and its data.
  Future<models.Site> updateAnalytics({
    required String siteId,
    required bool enabled,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}/analytics'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
    );

    final Map<String, dynamic> apiParams = {
      'enabled': enabled,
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

    return models.Site.fromMap(res.data);
  }

  /// Update the site active deployment. Use this endpoint to switch the code
  /// deployment that should be used when visitor opens your site.
  Future<models.Site> updateSiteDeployment({
    required String siteId,
    required String deploymentId,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}/deployment'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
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

    return models.Site.fromMap(res.data);
  }

  /// Get a list of all the site's code deployments. You can use the query params
  /// to filter your results.
  Future<models.DeploymentList> listDeployments({
    required String siteId,
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}/deployments'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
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

  /// Create a new site code deployment. Use this endpoint to upload a new
  /// version of your site code. To activate your newly uploaded code, you'll
  /// need to update the site's deployment to use your new deployment ID.
  Future<models.Deployment> createDeployment({
    required String siteId,
    required InputFile code,
    String? installCommand,
    String? buildCommand,
    String? outputDirectory,
    bool? activate,
    Function(UploadProgress)? onProgress,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}/deployments'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
    );

    final Map<String, dynamic> apiParams = {
      if (installCommand != null) 'installCommand': installCommand,
      if (buildCommand != null) 'buildCommand': buildCommand,
      if (outputDirectory != null) 'outputDirectory': outputDirectory,
      'code': code,
      if (activate != null) 'activate': activate,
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

  /// Create a new build for an existing site deployment. This endpoint allows
  /// you to rebuild a deployment with the updated site configuration, including
  /// its commands and output directory if they have been modified. The build
  /// process will be queued and executed asynchronously. The original
  /// deployment's code will be preserved and used for the new build.
  Future<models.Deployment> createDuplicateDeployment({
    required String siteId,
    required String deploymentId,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}/deployments/duplicate'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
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
  /// [listTemplates](https://appwrite.io/docs/products/sites/templates) to find
  /// the template details.
  Future<models.Deployment> createTemplateDeployment({
    required String siteId,
    required String repository,
    required String owner,
    required String rootDirectory,
    required enums.TemplateReferenceType type,
    required String reference,
    bool? activate,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}/deployments/template'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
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

  /// Create a deployment when a site is connected to VCS.
  ///
  /// This endpoint lets you create deployment from a branch, commit, or a tag.
  Future<models.Deployment> createVcsDeployment({
    required String siteId,
    required enums.VCSReferenceType type,
    required String reference,
    bool? activate,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}/deployments/vcs'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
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

  /// Get a site deployment by its unique ID.
  Future<models.Deployment> getDeployment({
    required String siteId,
    required String deploymentId,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    if (deploymentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "deploymentId"',
      );
    }

    final String apiPath = '/sites/{siteId}/deployments/{deploymentId}'
        .replaceAll(
          '{siteId}',
          _encodePath(siteId),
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

  /// Delete a site deployment by its unique ID.
  Future deleteDeployment({
    required String siteId,
    required String deploymentId,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    if (deploymentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "deploymentId"',
      );
    }

    final String apiPath = '/sites/{siteId}/deployments/{deploymentId}'
        .replaceAll(
          '{siteId}',
          _encodePath(siteId),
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

  /// Get a site deployment content by its unique ID. The endpoint response
  /// return with a 'Content-Disposition: attachment' header that tells the
  /// browser to start downloading the file to user downloads directory.
  Future<Uint8List> getDeploymentDownload({
    required String siteId,
    required String deploymentId,
    enums.DeploymentDownloadType? type,
    String? token,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    if (deploymentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "deploymentId"',
      );
    }

    final String apiPath = '/sites/{siteId}/deployments/{deploymentId}/download'
        .replaceAll(
          '{siteId}',
          _encodePath(siteId),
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

  /// Cancel an ongoing site deployment build. If the build is already in
  /// progress, it will be stopped and marked as canceled. If the build hasn't
  /// started yet, it will be marked as canceled without executing. You cannot
  /// cancel builds that have already completed (status 'ready') or failed. The
  /// response includes the final build status and details.
  Future<models.Deployment> updateDeploymentStatus({
    required String siteId,
    required String deploymentId,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    if (deploymentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "deploymentId"',
      );
    }

    final String apiPath = '/sites/{siteId}/deployments/{deploymentId}/status'
        .replaceAll(
          '{siteId}',
          _encodePath(siteId),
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

  /// Get a list of all site logs. You can use the query params to filter your
  /// results.
  Future<models.ExecutionList> listLogs({
    required String siteId,
    List<String>? queries,
    bool? total,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}/logs'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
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

  /// Get a site request log by its unique ID.
  Future<models.Execution> getLog({
    required String siteId,
    required String logId,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    if (logId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "logId"',
      );
    }

    final String apiPath = '/sites/{siteId}/logs/{logId}'
        .replaceAll(
          '{siteId}',
          _encodePath(siteId),
        )
        .replaceAll(
          '{logId}',
          _encodePath(logId),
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

  /// Delete a site log by its unique ID.
  Future deleteLog({
    required String siteId,
    required String logId,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    if (logId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "logId"',
      );
    }

    final String apiPath = '/sites/{siteId}/logs/{logId}'
        .replaceAll(
          '{siteId}',
          _encodePath(siteId),
        )
        .replaceAll(
          '{logId}',
          _encodePath(logId),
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

  /// Get a list of all variables of a specific site.
  Future<models.VariableList> listVariables({
    required String siteId,
    List<String>? queries,
    bool? total,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}/variables'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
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

  /// Create a new site variable. These variables can be accessed during build
  /// and runtime (server-side rendering) as environment variables.
  Future<models.Variable> createVariable({
    required String siteId,
    required String variableId,
    required String key,
    required String value,
    bool? secret,
    String? description,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    final String apiPath = '/sites/{siteId}/variables'.replaceAll(
      '{siteId}',
      _encodePath(siteId),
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
    required String siteId,
    required String variableId,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    if (variableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "variableId"',
      );
    }

    final String apiPath = '/sites/{siteId}/variables/{variableId}'
        .replaceAll(
          '{siteId}',
          _encodePath(siteId),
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
    required String siteId,
    required String variableId,
    String? key,
    String? value,
    bool? secret,
    String? description,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    if (variableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "variableId"',
      );
    }

    final String apiPath = '/sites/{siteId}/variables/{variableId}'
        .replaceAll(
          '{siteId}',
          _encodePath(siteId),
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
    required String siteId,
    required String variableId,
  }) async {
    if (siteId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "siteId"',
      );
    }

    if (variableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "variableId"',
      );
    }

    final String apiPath = '/sites/{siteId}/variables/{variableId}'
        .replaceAll(
          '{siteId}',
          _encodePath(siteId),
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
