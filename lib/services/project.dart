part of '../dart_appwrite.dart';

/// The Project service allows you to manage all the projects in your Appwrite
/// server.
class Project extends Service {
  Project(super.client);

  /// Get a project.
  Future<models.Project> get() async {
    final String apiPath = '/project';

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

    return models.Project.fromMap(res.data);
  }

  /// Delete a project.
  Future delete() async {
    final String apiPath = '/project';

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

  /// Update properties of a specific auth method. Use this endpoint to enable or
  /// disable a method in your project.
  Future<models.Project> updateAuthMethod({
    required enums.ProjectAuthMethodId methodId,
    required bool enabled,
  }) async {
    final String apiPath = '/project/auth-methods/{methodId}'.replaceAll(
      '{methodId}',
      _encodePath(methodId.value),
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

    return models.Project.fromMap(res.data);
  }

  /// Get a list of all environments of the project. You can use the query params
  /// to filter your results. An environment is listed by its ID, the one passed
  /// in the `X-Appwrite-Environment` header to act in it.
  Future<models.EnvironmentList> listEnvironments({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/project/environments';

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

    return models.EnvironmentList.fromMap(res.data);
  }

  /// Create a new environment of the project. An environment is a separate
  /// project in the same organization and region, with its own resources and
  /// users. Its usage is billed under the project it belongs to. Requests act in
  /// the environment when they carry the project's ID in the
  /// `X-Appwrite-Project` header and the environment's ID in the
  /// `X-Appwrite-Environment` header; the environment has no project ID of its
  /// own to pass.
  ///
  /// Pass `resources` to copy the project into the environment. The environment
  /// is returned at once and the copy runs as a migration of the environment,
  /// listed by its migrations routes and announced on its `migrations.*`
  /// realtime events; a resource whose ID can be chosen keeps it. Users are
  /// copied newest first and at most 90 of them, so the environment keeps room
  /// under its limit of 100 users for test accounts, and the memberships of
  /// users left behind are not copied.
  Future<models.Environment> createEnvironment({
    required String environmentId,
    required String name,
    List<enums.EnvironmentResource>? resources,
  }) async {
    final String apiPath = '/project/environments';

    final Map<String, dynamic> apiParams = {
      'environmentId': environmentId,
      'name': name,
      if (resources != null)
        'resources': resources?.map((e) => e.value).toList(),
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

    return models.Environment.fromMap(res.data);
  }

  /// Get an environment of the project by its ID, the one passed in the
  /// `X-Appwrite-Environment` header to act in it.
  Future<models.Environment> getEnvironment({
    required String environmentId,
  }) async {
    if (environmentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "environmentId"',
      );
    }

    final String apiPath = '/project/environments/{environmentId}'.replaceAll(
      '{environmentId}',
      _encodePath(environmentId),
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

    return models.Environment.fromMap(res.data);
  }

  /// Update the name of an environment of the project. The environment ID cannot
  /// be changed.
  Future<models.Environment> updateEnvironment({
    required String environmentId,
    required String name,
  }) async {
    if (environmentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "environmentId"',
      );
    }

    final String apiPath = '/project/environments/{environmentId}'.replaceAll(
      '{environmentId}',
      _encodePath(environmentId),
    );

    final Map<String, dynamic> apiParams = {
      'name': name,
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

    return models.Environment.fromMap(res.data);
  }

  /// Delete an environment of the project, with all of its resources and users.
  Future deleteEnvironment({
    required String environmentId,
  }) async {
    if (environmentId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "environmentId"',
      );
    }

    final String apiPath = '/project/environments/{environmentId}'.replaceAll(
      '{environmentId}',
      _encodePath(environmentId),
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

  /// Get a list of all API keys from the current project.
  Future<models.KeyList> listKeys({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/project/keys';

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

    return models.KeyList.fromMap(res.data);
  }

  /// Create a new ephemeral API key. It's recommended to have multiple API keys
  /// with strict scopes for separate functions within your project.
  ///
  /// You can also create a standard API key if you need a longer-lived key
  /// instead.
  Future<models.EphemeralKey> createEphemeralKey({
    required List<enums.ProjectKeyScopes> scopes,
    required int duration,
  }) async {
    final String apiPath = '/project/keys/ephemeral';

    final Map<String, dynamic> apiParams = {
      'scopes': scopes.map((e) => e.value).toList(),
      'duration': duration,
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

    return models.EphemeralKey.fromMap(res.data);
  }

  /// Get a key by its unique ID.
  Future<models.Key> getKey({
    required String keyId,
  }) async {
    if (keyId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "keyId"',
      );
    }

    final String apiPath = '/project/keys/{keyId}'.replaceAll(
      '{keyId}',
      _encodePath(keyId),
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

    return models.Key.fromMap(res.data);
  }

  /// Update a key by its unique ID. Use this endpoint to update the name,
  /// scopes, or expiration time of an API key.
  Future<models.Key> updateKey({
    required String keyId,
    required String name,
    required List<enums.ProjectKeyScopes> scopes,
    String? expire,
    String? description,
  }) async {
    if (keyId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "keyId"',
      );
    }

    final String apiPath = '/project/keys/{keyId}'.replaceAll(
      '{keyId}',
      _encodePath(keyId),
    );

    final Map<String, dynamic> apiParams = {
      'name': name,
      'scopes': scopes.map((e) => e.value).toList(),
      if (expire != null) 'expire': expire,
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

    return models.Key.fromMap(res.data);
  }

  /// Delete a key by its unique ID. Once deleted, the key can no longer be used
  /// to authenticate API calls.
  Future deleteKey({
    required String keyId,
  }) async {
    if (keyId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "keyId"',
      );
    }

    final String apiPath = '/project/keys/{keyId}'.replaceAll(
      '{keyId}',
      _encodePath(keyId),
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

  /// Update the project labels. Labels can be used to easily filter projects in
  /// an organization.
  Future<models.Project> updateLabels({
    required List<String> labels,
  }) async {
    final String apiPath = '/project/labels';

    final Map<String, dynamic> apiParams = {
      'labels': labels,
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

    return models.Project.fromMap(res.data);
  }

  /// Update the LDAP configuration for your project. Use this endpoint to
  /// connect your project to an LDAP directory, such as OpenLDAP or Active
  /// Directory, so users can sign in with their directory credentials. Omitted
  /// parameters keep their stored value. Enabling LDAP connects to the directory
  /// and binds as the service account, so a project cannot be left enabled with
  /// a configuration that cannot sign anyone in.
  Future<models.Project> updateLDAP({
    bool? enabled,
    List<String>? hosts,
    int? port,
    enums.ProjectLDAPEncryption? encryption,
    bool? verification,
    String? certificate,
    int? timeout,
    String? baseDn,
    String? bindDn,
    String? bindPassword,
    String? userFilter,
    String? requiredGroupDn,
    String? idAttribute,
    String? emailAttribute,
    String? nameAttribute,
    String? phoneAttribute,
  }) async {
    final String apiPath = '/project/ldap';

    final Map<String, dynamic> apiParams = {
      if (enabled != null) 'enabled': enabled,
      if (hosts != null) 'hosts': hosts,
      if (port != null) 'port': port,
      if (encryption != null) 'encryption': encryption?.value,
      if (verification != null) 'verification': verification,
      if (certificate != null) 'certificate': certificate,
      if (timeout != null) 'timeout': timeout,
      if (baseDn != null) 'baseDn': baseDn,
      if (bindDn != null) 'bindDn': bindDn,
      if (bindPassword != null) 'bindPassword': bindPassword,
      if (userFilter != null) 'userFilter': userFilter,
      if (requiredGroupDn != null) 'requiredGroupDn': requiredGroupDn,
      if (idAttribute != null) 'idAttribute': idAttribute,
      if (emailAttribute != null) 'emailAttribute': emailAttribute,
      if (nameAttribute != null) 'nameAttribute': nameAttribute,
      if (phoneAttribute != null) 'phoneAttribute': phoneAttribute,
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

    return models.Project.fromMap(res.data);
  }

  /// Test the stored LDAP configuration against the directory without signing
  /// anyone in. Connects to the directory, binds as the service account and
  /// reads the base DN. Pass a username to also look the user up and check the
  /// required group, and a password to also verify it. The error names the step
  /// that failed.
  Future createLDAPTest({
    String? username,
    String? password,
  }) async {
    final String apiPath = '/project/ldap/tests';

    final Map<String, dynamic> apiParams = {
      if (username != null) 'username': username,
      if (password != null) 'password': password,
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

    return res.data;
  }

  /// Get a list of all mock phones in the project. This endpoint returns an
  /// array of all mock phones and their OTPs.
  Future<models.MockNumberList> listMockPhones({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/project/mock-phones';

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

    return models.MockNumberList.fromMap(res.data);
  }

  /// Create a new mock phone for your project. Use this endpoint to register a
  /// mock phone number and its sign-in OTP for your testers.
  Future<models.MockNumber> createMockPhone({
    required String number,
    required String otp,
  }) async {
    final String apiPath = '/project/mock-phones';

    final Map<String, dynamic> apiParams = {
      'number': number,
      'otp': otp,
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

    return models.MockNumber.fromMap(res.data);
  }

  /// Get a mock phone by its unique number. This endpoint returns the mock
  /// phone's OTP.
  Future<models.MockNumber> getMockPhone({
    required String number,
  }) async {
    if (number.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "number"',
      );
    }

    final String apiPath = '/project/mock-phones/{number}'.replaceAll(
      '{number}',
      _encodePath(number),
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

    return models.MockNumber.fromMap(res.data);
  }

  /// Update a mock phone by its unique number. Use this endpoint to update the
  /// mock phone's OTP.
  Future<models.MockNumber> updateMockPhone({
    required String number,
    required String otp,
  }) async {
    if (number.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "number"',
      );
    }

    final String apiPath = '/project/mock-phones/{number}'.replaceAll(
      '{number}',
      _encodePath(number),
    );

    final Map<String, dynamic> apiParams = {
      'otp': otp,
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

    return models.MockNumber.fromMap(res.data);
  }

  /// Delete a mock phone by its unique number. This endpoint removes the mock
  /// phone and its OTP configuration from the project.
  Future deleteMockPhone({
    required String number,
  }) async {
    if (number.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "number"',
      );
    }

    final String apiPath = '/project/mock-phones/{number}'.replaceAll(
      '{number}',
      _encodePath(number),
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

  /// Get a list of all OAuth2 providers supported by the server, along with the
  /// project's configuration for each. Credential fields are write-only and
  /// always returned empty.
  Future<models.OAuth2ProviderList> listOAuth2Providers({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/project/oauth2';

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

    return models.OAuth2ProviderList.fromMap(res.data);
  }

  /// Update the OAuth2 server (OIDC provider) configuration.
  Future<models.Project> updateOAuth2Server({
    required bool enabled,
    required String authorizationUrl,
    List<String>? scopes,
    List<String>? authorizationDetailsTypes,
    int? accessTokenDuration,
    int? refreshTokenDuration,
    int? publicAccessTokenDuration,
    int? publicRefreshTokenDuration,
    int? installationAccessTokenDuration,
    bool? confidentialPkce,
    String? verificationUrl,
    int? userCodeLength,
    String? userCodeFormat,
    int? deviceCodeDuration,
    List<String>? defaultScopes,
    List<String>? installationScopes,
  }) async {
    final String apiPath = '/project/oauth2-server';

    final Map<String, dynamic> apiParams = {
      'enabled': enabled,
      'authorizationUrl': authorizationUrl,
      if (scopes != null) 'scopes': scopes,
      if (authorizationDetailsTypes != null)
        'authorizationDetailsTypes': authorizationDetailsTypes,
      if (accessTokenDuration != null)
        'accessTokenDuration': accessTokenDuration,
      if (refreshTokenDuration != null)
        'refreshTokenDuration': refreshTokenDuration,
      if (publicAccessTokenDuration != null)
        'publicAccessTokenDuration': publicAccessTokenDuration,
      if (publicRefreshTokenDuration != null)
        'publicRefreshTokenDuration': publicRefreshTokenDuration,
      if (installationAccessTokenDuration != null)
        'installationAccessTokenDuration': installationAccessTokenDuration,
      if (confidentialPkce != null) 'confidentialPkce': confidentialPkce,
      if (verificationUrl != null) 'verificationUrl': verificationUrl,
      if (userCodeLength != null) 'userCodeLength': userCodeLength,
      if (userCodeFormat != null) 'userCodeFormat': userCodeFormat,
      if (deviceCodeDuration != null) 'deviceCodeDuration': deviceCodeDuration,
      if (defaultScopes != null) 'defaultScopes': defaultScopes,
      if (installationScopes != null) 'installationScopes': installationScopes,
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

    return models.Project.fromMap(res.data);
  }

  /// Update the project OAuth2 Amazon configuration.
  Future<models.OAuth2Amazon> updateOAuth2Amazon({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/amazon';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Amazon.fromMap(res.data);
  }

  /// Update the project OAuth2 Apple configuration.
  Future<models.OAuth2Apple> updateOAuth2Apple({
    String? serviceId,
    String? keyId,
    String? teamId,
    String? p8File,
    bool? enabled,
    List<String>? nativeClientIds,
    bool? nativeEnabled,
  }) async {
    final String apiPath = '/project/oauth2/apple';

    final Map<String, dynamic> apiParams = {
      if (serviceId != null) 'serviceId': serviceId,
      if (keyId != null) 'keyId': keyId,
      if (teamId != null) 'teamId': teamId,
      if (p8File != null) 'p8File': p8File,
      if (enabled != null) 'enabled': enabled,
      if (nativeClientIds != null) 'nativeClientIds': nativeClientIds,
      if (nativeEnabled != null) 'nativeEnabled': nativeEnabled,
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

    return models.OAuth2Apple.fromMap(res.data);
  }

  /// Update the project OAuth2 Appwrite configuration.
  Future<models.OAuth2Appwrite> updateOAuth2Appwrite({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/appwrite';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Appwrite.fromMap(res.data);
  }

  /// Update the project OAuth2 Atlassian configuration.
  Future<models.OAuth2Atlassian> updateOAuth2Atlassian({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/atlassian';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Atlassian.fromMap(res.data);
  }

  /// Update the project OAuth2 Auth0 configuration.
  Future<models.OAuth2Auth0> updateOAuth2Auth0({
    String? clientId,
    String? clientSecret,
    String? endpoint,
    bool? enabled,
    List<enums.ProjectOAuth2Auth0Prompt>? prompt,
  }) async {
    final String apiPath = '/project/oauth2/auth0';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (endpoint != null) 'endpoint': endpoint,
      if (enabled != null) 'enabled': enabled,
      if (prompt != null) 'prompt': prompt?.map((e) => e.value).toList(),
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

    return models.OAuth2Auth0.fromMap(res.data);
  }

  /// Update the project OAuth2 Authentik configuration.
  Future<models.OAuth2Authentik> updateOAuth2Authentik({
    String? clientId,
    String? clientSecret,
    String? endpoint,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/authentik';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (endpoint != null) 'endpoint': endpoint,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Authentik.fromMap(res.data);
  }

  /// Update the project OAuth2 Autodesk configuration.
  Future<models.OAuth2Autodesk> updateOAuth2Autodesk({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/autodesk';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Autodesk.fromMap(res.data);
  }

  /// Update the project OAuth2 Bird configuration.
  Future<models.OAuth2Bird> updateOAuth2Bird({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/bird';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Bird.fromMap(res.data);
  }

  /// Update the project OAuth2 Bitbucket configuration.
  Future<models.OAuth2Bitbucket> updateOAuth2Bitbucket({
    String? key,
    String? secret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/bitbucket';

    final Map<String, dynamic> apiParams = {
      if (key != null) 'key': key,
      if (secret != null) 'secret': secret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Bitbucket.fromMap(res.data);
  }

  /// Update the project OAuth2 Bitly configuration.
  Future<models.OAuth2Bitly> updateOAuth2Bitly({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/bitly';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Bitly.fromMap(res.data);
  }

  /// Update the project OAuth2 Box configuration.
  Future<models.OAuth2Box> updateOAuth2Box({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/box';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Box.fromMap(res.data);
  }

  /// Update the project OAuth2 Clerk configuration.
  Future<models.OAuth2Clerk> updateOAuth2Clerk({
    String? clientId,
    String? clientSecret,
    String? endpoint,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/clerk';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (endpoint != null) 'endpoint': endpoint,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Clerk.fromMap(res.data);
  }

  /// Update the project OAuth2 Cloudflare configuration.
  Future<models.OAuth2Cloudflare> updateOAuth2Cloudflare({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/cloudflare';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Cloudflare.fromMap(res.data);
  }

  /// Update the project OAuth2 Dailymotion configuration.
  Future<models.OAuth2Dailymotion> updateOAuth2Dailymotion({
    String? apiKey,
    String? apiSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/dailymotion';

    final Map<String, dynamic> apiParams = {
      if (apiKey != null) 'apiKey': apiKey,
      if (apiSecret != null) 'apiSecret': apiSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Dailymotion.fromMap(res.data);
  }

  /// Update the project OAuth2 Discord configuration.
  Future<models.OAuth2Discord> updateOAuth2Discord({
    String? clientId,
    String? clientSecret,
    bool? enabled,
    List<enums.ProjectOAuth2DiscordPrompt>? prompt,
  }) async {
    final String apiPath = '/project/oauth2/discord';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
      if (prompt != null) 'prompt': prompt?.map((e) => e.value).toList(),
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

    return models.OAuth2Discord.fromMap(res.data);
  }

  /// Update the project OAuth2 Disqus configuration.
  Future<models.OAuth2Disqus> updateOAuth2Disqus({
    String? publicKey,
    String? secretKey,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/disqus';

    final Map<String, dynamic> apiParams = {
      if (publicKey != null) 'publicKey': publicKey,
      if (secretKey != null) 'secretKey': secretKey,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Disqus.fromMap(res.data);
  }

  /// Update the project OAuth2 Dropbox configuration.
  Future<models.OAuth2Dropbox> updateOAuth2Dropbox({
    String? appKey,
    String? appSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/dropbox';

    final Map<String, dynamic> apiParams = {
      if (appKey != null) 'appKey': appKey,
      if (appSecret != null) 'appSecret': appSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Dropbox.fromMap(res.data);
  }

  /// Update the project OAuth2 Etsy configuration.
  Future<models.OAuth2Etsy> updateOAuth2Etsy({
    String? keyString,
    String? sharedSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/etsy';

    final Map<String, dynamic> apiParams = {
      if (keyString != null) 'keyString': keyString,
      if (sharedSecret != null) 'sharedSecret': sharedSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Etsy.fromMap(res.data);
  }

  /// Update the project OAuth2 Facebook configuration.
  Future<models.OAuth2Facebook> updateOAuth2Facebook({
    String? appId,
    String? appSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/facebook';

    final Map<String, dynamic> apiParams = {
      if (appId != null) 'appId': appId,
      if (appSecret != null) 'appSecret': appSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Facebook.fromMap(res.data);
  }

  /// Update the project OAuth2 Figma configuration.
  Future<models.OAuth2Figma> updateOAuth2Figma({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/figma';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Figma.fromMap(res.data);
  }

  /// Update the project OAuth2 FusionAuth configuration.
  Future<models.OAuth2FusionAuth> updateOAuth2FusionAuth({
    String? clientId,
    String? clientSecret,
    String? endpoint,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/fusionauth';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (endpoint != null) 'endpoint': endpoint,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2FusionAuth.fromMap(res.data);
  }

  /// Update the project OAuth2 GitHub configuration.
  Future<models.OAuth2Github> updateOAuth2GitHub({
    String? clientId,
    String? clientSecret,
    bool? enabled,
    List<enums.ProjectOAuth2GitHubPrompt>? prompt,
  }) async {
    final String apiPath = '/project/oauth2/github';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
      if (prompt != null) 'prompt': prompt?.map((e) => e.value).toList(),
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

    return models.OAuth2Github.fromMap(res.data);
  }

  /// Update the project OAuth2 Gitlab configuration.
  Future<models.OAuth2Gitlab> updateOAuth2Gitlab({
    String? applicationId,
    String? secret,
    String? endpoint,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/gitlab';

    final Map<String, dynamic> apiParams = {
      if (applicationId != null) 'applicationId': applicationId,
      if (secret != null) 'secret': secret,
      if (endpoint != null) 'endpoint': endpoint,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Gitlab.fromMap(res.data);
  }

  /// Update the project OAuth2 Google configuration.
  Future<models.OAuth2Google> updateOAuth2Google({
    String? clientId,
    String? clientSecret,
    List<enums.ProjectOAuth2GooglePrompt>? prompt,
    bool? enabled,
    List<String>? nativeClientIds,
    bool? nativeEnabled,
  }) async {
    final String apiPath = '/project/oauth2/google';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (prompt != null) 'prompt': prompt?.map((e) => e.value).toList(),
      if (enabled != null) 'enabled': enabled,
      if (nativeClientIds != null) 'nativeClientIds': nativeClientIds,
      if (nativeEnabled != null) 'nativeEnabled': nativeEnabled,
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

    return models.OAuth2Google.fromMap(res.data);
  }

  /// Update the project OAuth2 Hugging Face configuration.
  Future<models.OAuth2HuggingFace> updateOAuth2HuggingFace({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/huggingface';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2HuggingFace.fromMap(res.data);
  }

  /// Update the project OAuth2 Instagram configuration.
  Future<models.OAuth2Instagram> updateOAuth2Instagram({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/instagram';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Instagram.fromMap(res.data);
  }

  /// Update the project OAuth2 Kakao configuration.
  Future<models.OAuth2Kakao> updateOAuth2Kakao({
    String? clientId,
    String? clientSecret,
    bool? enabled,
    List<enums.ProjectOAuth2KakaoPrompt>? prompt,
  }) async {
    final String apiPath = '/project/oauth2/kakao';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
      if (prompt != null) 'prompt': prompt?.map((e) => e.value).toList(),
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

    return models.OAuth2Kakao.fromMap(res.data);
  }

  /// Update the project OAuth2 Keycloak configuration.
  Future<models.OAuth2Keycloak> updateOAuth2Keycloak({
    String? clientId,
    String? clientSecret,
    String? endpoint,
    String? realmName,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/keycloak';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (endpoint != null) 'endpoint': endpoint,
      if (realmName != null) 'realmName': realmName,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Keycloak.fromMap(res.data);
  }

  /// Update the project OAuth2 Kick configuration.
  Future<models.OAuth2Kick> updateOAuth2Kick({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/kick';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Kick.fromMap(res.data);
  }

  /// Update the project OAuth2 LINE configuration.
  Future<models.OAuth2Line> updateOAuth2Line({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/line';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Line.fromMap(res.data);
  }

  /// Update the project OAuth2 Linear configuration.
  Future<models.OAuth2Linear> updateOAuth2Linear({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/linear';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Linear.fromMap(res.data);
  }

  /// Update the project OAuth2 Linkedin configuration.
  Future<models.OAuth2Linkedin> updateOAuth2Linkedin({
    String? clientId,
    String? primaryClientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/linkedin';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (primaryClientSecret != null)
        'primaryClientSecret': primaryClientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Linkedin.fromMap(res.data);
  }

  /// Update the project OAuth2 Microsoft configuration.
  Future<models.OAuth2Microsoft> updateOAuth2Microsoft({
    String? applicationId,
    String? applicationSecret,
    String? tenant,
    bool? enabled,
    List<enums.ProjectOAuth2MicrosoftPrompt>? prompt,
  }) async {
    final String apiPath = '/project/oauth2/microsoft';

    final Map<String, dynamic> apiParams = {
      if (applicationId != null) 'applicationId': applicationId,
      if (applicationSecret != null) 'applicationSecret': applicationSecret,
      if (tenant != null) 'tenant': tenant,
      if (enabled != null) 'enabled': enabled,
      if (prompt != null) 'prompt': prompt?.map((e) => e.value).toList(),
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

    return models.OAuth2Microsoft.fromMap(res.data);
  }

  /// Update the project OAuth2 Naver configuration.
  Future<models.OAuth2Naver> updateOAuth2Naver({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/naver';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Naver.fromMap(res.data);
  }

  /// Update the project OAuth2 Netlify configuration.
  Future<models.OAuth2Netlify> updateOAuth2Netlify({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/netlify';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Netlify.fromMap(res.data);
  }

  /// Update the project OAuth2 Notion configuration.
  Future<models.OAuth2Notion> updateOAuth2Notion({
    String? oauthClientId,
    String? oauthClientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/notion';

    final Map<String, dynamic> apiParams = {
      if (oauthClientId != null) 'oauthClientId': oauthClientId,
      if (oauthClientSecret != null) 'oauthClientSecret': oauthClientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Notion.fromMap(res.data);
  }

  /// Update the project OAuth2 Oidc configuration.
  Future<models.OAuth2Oidc> updateOAuth2Oidc({
    String? clientId,
    String? clientSecret,
    String? wellKnownURL,
    String? authorizationURL,
    String? tokenURL,
    String? userInfoURL,
    List<enums.ProjectOAuth2OidcPrompt>? prompt,
    int? maxAge,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/oidc';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (wellKnownURL != null) 'wellKnownURL': wellKnownURL,
      if (authorizationURL != null) 'authorizationURL': authorizationURL,
      if (tokenURL != null) 'tokenURL': tokenURL,
      if (userInfoURL != null) 'userInfoURL': userInfoURL,
      if (prompt != null) 'prompt': prompt?.map((e) => e.value).toList(),
      if (maxAge != null) 'maxAge': maxAge,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Oidc.fromMap(res.data);
  }

  /// Update the project OAuth2 Okta configuration.
  Future<models.OAuth2Okta> updateOAuth2Okta({
    String? clientId,
    String? clientSecret,
    String? domain,
    String? authorizationServerId,
    bool? enabled,
    List<enums.ProjectOAuth2OktaPrompt>? prompt,
  }) async {
    final String apiPath = '/project/oauth2/okta';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (domain != null) 'domain': domain,
      if (authorizationServerId != null)
        'authorizationServerId': authorizationServerId,
      if (enabled != null) 'enabled': enabled,
      if (prompt != null) 'prompt': prompt?.map((e) => e.value).toList(),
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

    return models.OAuth2Okta.fromMap(res.data);
  }

  /// Update the project OAuth2 Patreon configuration.
  Future<models.OAuth2Patreon> updateOAuth2Patreon({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/patreon';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Patreon.fromMap(res.data);
  }

  /// Update the project OAuth2 Paypal configuration.
  Future<models.OAuth2Paypal> updateOAuth2Paypal({
    String? clientId,
    String? secretKey,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/paypal';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (secretKey != null) 'secretKey': secretKey,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Paypal.fromMap(res.data);
  }

  /// Update the project OAuth2 PaypalSandbox configuration.
  Future<models.OAuth2Paypal> updateOAuth2PaypalSandbox({
    String? clientId,
    String? secretKey,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/paypalSandbox';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (secretKey != null) 'secretKey': secretKey,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Paypal.fromMap(res.data);
  }

  /// Update the project OAuth2 Podio configuration.
  Future<models.OAuth2Podio> updateOAuth2Podio({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/podio';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Podio.fromMap(res.data);
  }

  /// Update the project OAuth2 Railway configuration.
  Future<models.OAuth2Railway> updateOAuth2Railway({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/railway';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Railway.fromMap(res.data);
  }

  /// Update the project OAuth2 Reddit configuration.
  Future<models.OAuth2Reddit> updateOAuth2Reddit({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/reddit';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Reddit.fromMap(res.data);
  }

  /// Update the project OAuth2 Resend configuration.
  Future<models.OAuth2Resend> updateOAuth2Resend({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/resend';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Resend.fromMap(res.data);
  }

  /// Update the project OAuth2 Roblox configuration.
  Future<models.OAuth2Roblox> updateOAuth2Roblox({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/roblox';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Roblox.fromMap(res.data);
  }

  /// Update the project OAuth2 Salesforce configuration.
  Future<models.OAuth2Salesforce> updateOAuth2Salesforce({
    String? customerKey,
    String? customerSecret,
    bool? enabled,
    List<enums.ProjectOAuth2SalesforcePrompt>? prompt,
  }) async {
    final String apiPath = '/project/oauth2/salesforce';

    final Map<String, dynamic> apiParams = {
      if (customerKey != null) 'customerKey': customerKey,
      if (customerSecret != null) 'customerSecret': customerSecret,
      if (enabled != null) 'enabled': enabled,
      if (prompt != null) 'prompt': prompt?.map((e) => e.value).toList(),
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

    return models.OAuth2Salesforce.fromMap(res.data);
  }

  /// Update the project OAuth2 Slack configuration.
  Future<models.OAuth2Slack> updateOAuth2Slack({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/slack';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Slack.fromMap(res.data);
  }

  /// Update the project OAuth2 Spotify configuration.
  Future<models.OAuth2Spotify> updateOAuth2Spotify({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/spotify';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Spotify.fromMap(res.data);
  }

  /// Update the project OAuth2 Strava configuration.
  Future<models.OAuth2Strava> updateOAuth2Strava({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/strava';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Strava.fromMap(res.data);
  }

  /// Update the project OAuth2 Stripe configuration.
  Future<models.OAuth2Stripe> updateOAuth2Stripe({
    String? clientId,
    String? apiSecretKey,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/stripe';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (apiSecretKey != null) 'apiSecretKey': apiSecretKey,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Stripe.fromMap(res.data);
  }

  /// Update the project OAuth2 Supabase configuration.
  Future<models.OAuth2Supabase> updateOAuth2Supabase({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/supabase';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Supabase.fromMap(res.data);
  }

  /// Update the project OAuth2 TikTok configuration.
  Future<models.OAuth2TikTok> updateOAuth2TikTok({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/tiktok';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2TikTok.fromMap(res.data);
  }

  /// Update the project OAuth2 Tradeshift configuration.
  Future<models.OAuth2Tradeshift> updateOAuth2Tradeshift({
    String? oauth2ClientId,
    String? oauth2ClientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/tradeshift';

    final Map<String, dynamic> apiParams = {
      if (oauth2ClientId != null) 'oauth2ClientId': oauth2ClientId,
      if (oauth2ClientSecret != null) 'oauth2ClientSecret': oauth2ClientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Tradeshift.fromMap(res.data);
  }

  /// Update the project OAuth2 Tradeshift Sandbox configuration.
  Future<models.OAuth2Tradeshift> updateOAuth2TradeshiftSandbox({
    String? oauth2ClientId,
    String? oauth2ClientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/tradeshiftBox';

    final Map<String, dynamic> apiParams = {
      if (oauth2ClientId != null) 'oauth2ClientId': oauth2ClientId,
      if (oauth2ClientSecret != null) 'oauth2ClientSecret': oauth2ClientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Tradeshift.fromMap(res.data);
  }

  /// Update the project OAuth2 Twitch configuration.
  Future<models.OAuth2Twitch> updateOAuth2Twitch({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/twitch';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Twitch.fromMap(res.data);
  }

  /// Update the project OAuth2 Vercel configuration.
  Future<models.OAuth2Vercel> updateOAuth2Vercel({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/vercel';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Vercel.fromMap(res.data);
  }

  /// Update the project OAuth2 Vipps MobilePay configuration.
  Future<models.OAuth2Vipps> updateOAuth2Vipps({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/vipps';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Vipps.fromMap(res.data);
  }

  /// Update the project OAuth2 Vipps MobilePay Sandbox configuration.
  Future<models.OAuth2Vipps> updateOAuth2VippsSandbox({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/vippsSandbox';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Vipps.fromMap(res.data);
  }

  /// Update the project OAuth2 VK configuration.
  Future<models.OAuth2VK> updateOAuth2VK({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/vk';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2VK.fromMap(res.data);
  }

  /// Update the project OAuth2 Webflow configuration.
  Future<models.OAuth2Webflow> updateOAuth2Webflow({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/webflow';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Webflow.fromMap(res.data);
  }

  /// Update the project OAuth2 WordPress configuration.
  Future<models.OAuth2WordPress> updateOAuth2WordPress({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/wordpress';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2WordPress.fromMap(res.data);
  }

  /// Update the project OAuth2 WorkOS configuration.
  Future<models.OAuth2WorkOS> updateOAuth2WorkOS({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/workos';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2WorkOS.fromMap(res.data);
  }

  /// Update the project OAuth2 X configuration.
  Future<models.OAuth2X> updateOAuth2X({
    String? customerKey,
    String? secretKey,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/x';

    final Map<String, dynamic> apiParams = {
      if (customerKey != null) 'customerKey': customerKey,
      if (secretKey != null) 'secretKey': secretKey,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2X.fromMap(res.data);
  }

  /// Update the project OAuth2 Yahoo configuration.
  Future<models.OAuth2Yahoo> updateOAuth2Yahoo({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/yahoo';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Yahoo.fromMap(res.data);
  }

  /// Update the project OAuth2 Yandex configuration.
  Future<models.OAuth2Yandex> updateOAuth2Yandex({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/yandex';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Yandex.fromMap(res.data);
  }

  /// Update the project OAuth2 Zoho configuration.
  Future<models.OAuth2Zoho> updateOAuth2Zoho({
    String? clientId,
    String? clientSecret,
    bool? enabled,
    List<enums.ProjectOAuth2ZohoPrompt>? prompt,
  }) async {
    final String apiPath = '/project/oauth2/zoho';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
      if (prompt != null) 'prompt': prompt?.map((e) => e.value).toList(),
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

    return models.OAuth2Zoho.fromMap(res.data);
  }

  /// Update the project OAuth2 Zoom configuration.
  Future<models.OAuth2Zoom> updateOAuth2Zoom({
    String? clientId,
    String? clientSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/project/oauth2/zoom';

    final Map<String, dynamic> apiParams = {
      if (clientId != null) 'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (enabled != null) 'enabled': enabled,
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

    return models.OAuth2Zoom.fromMap(res.data);
  }

  /// Get a single OAuth2 provider configuration. Credential fields (client
  /// secret, p8 file, key/team IDs) are write-only and always returned empty.
  Future<models.Model> getOAuth2Provider({
    required enums.ProjectOAuthProviderId providerId,
  }) async {
    final String apiPath = '/project/oauth2/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId.value),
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
      if (response['\$id'] == "github") {
        return models.OAuth2Github.fromMap(response);
      }
      if (response['\$id'] == "discord") {
        return models.OAuth2Discord.fromMap(response);
      }
      if (response['\$id'] == "figma") {
        return models.OAuth2Figma.fromMap(response);
      }
      if (response['\$id'] == "dropbox") {
        return models.OAuth2Dropbox.fromMap(response);
      }
      if (response['\$id'] == "dailymotion") {
        return models.OAuth2Dailymotion.fromMap(response);
      }
      if (response['\$id'] == "bitbucket") {
        return models.OAuth2Bitbucket.fromMap(response);
      }
      if (response['\$id'] == "bitly") {
        return models.OAuth2Bitly.fromMap(response);
      }
      if (response['\$id'] == "box") {
        return models.OAuth2Box.fromMap(response);
      }
      if (response['\$id'] == "autodesk") {
        return models.OAuth2Autodesk.fromMap(response);
      }
      if (response['\$id'] == "google") {
        return models.OAuth2Google.fromMap(response);
      }
      if (response['\$id'] == "zoom") {
        return models.OAuth2Zoom.fromMap(response);
      }
      if (response['\$id'] == "zoho") {
        return models.OAuth2Zoho.fromMap(response);
      }
      if (response['\$id'] == "yandex") {
        return models.OAuth2Yandex.fromMap(response);
      }
      if (response['\$id'] == "x") {
        return models.OAuth2X.fromMap(response);
      }
      if (response['\$id'] == "wordpress") {
        return models.OAuth2WordPress.fromMap(response);
      }
      if (response['\$id'] == "webflow") {
        return models.OAuth2Webflow.fromMap(response);
      }
      if (response['\$id'] == "twitch") {
        return models.OAuth2Twitch.fromMap(response);
      }
      if (response['\$id'] == "stripe") {
        return models.OAuth2Stripe.fromMap(response);
      }
      if (response['\$id'] == "spotify") {
        return models.OAuth2Spotify.fromMap(response);
      }
      if (response['\$id'] == "slack") {
        return models.OAuth2Slack.fromMap(response);
      }
      if (response['\$id'] == "podio") {
        return models.OAuth2Podio.fromMap(response);
      }
      if (response['\$id'] == "notion") {
        return models.OAuth2Notion.fromMap(response);
      }
      if (response['\$id'] == "salesforce") {
        return models.OAuth2Salesforce.fromMap(response);
      }
      if (response['\$id'] == "yahoo") {
        return models.OAuth2Yahoo.fromMap(response);
      }
      if (response['\$id'] == "huggingface") {
        return models.OAuth2HuggingFace.fromMap(response);
      }
      if (response['\$id'] == "instagram") {
        return models.OAuth2Instagram.fromMap(response);
      }
      if (response['\$id'] == "patreon") {
        return models.OAuth2Patreon.fromMap(response);
      }
      if (response['\$id'] == "strava") {
        return models.OAuth2Strava.fromMap(response);
      }
      if (response['\$id'] == "vk") {
        return models.OAuth2VK.fromMap(response);
      }
      if (response['\$id'] == "netlify") {
        return models.OAuth2Netlify.fromMap(response);
      }
      if (response['\$id'] == "clerk") {
        return models.OAuth2Clerk.fromMap(response);
      }
      if (response['\$id'] == "supabase") {
        return models.OAuth2Supabase.fromMap(response);
      }
      if (response['\$id'] == "railway") {
        return models.OAuth2Railway.fromMap(response);
      }
      if (response['\$id'] == "reddit") {
        return models.OAuth2Reddit.fromMap(response);
      }
      if (response['\$id'] == "vercel") {
        return models.OAuth2Vercel.fromMap(response);
      }
      if (response['\$id'] == "atlassian") {
        return models.OAuth2Atlassian.fromMap(response);
      }
      if (response['\$id'] == "line") {
        return models.OAuth2Line.fromMap(response);
      }
      if (response['\$id'] == "linear") {
        return models.OAuth2Linear.fromMap(response);
      }
      if (response['\$id'] == "roblox") {
        return models.OAuth2Roblox.fromMap(response);
      }
      if (response['\$id'] == "workos") {
        return models.OAuth2WorkOS.fromMap(response);
      }
      if (response['\$id'] == "resend") {
        return models.OAuth2Resend.fromMap(response);
      }
      if (response['\$id'] == "bird") {
        return models.OAuth2Bird.fromMap(response);
      }
      if (response['\$id'] == "cloudflare") {
        return models.OAuth2Cloudflare.fromMap(response);
      }
      if (response['\$id'] == "linkedin") {
        return models.OAuth2Linkedin.fromMap(response);
      }
      if (response['\$id'] == "disqus") {
        return models.OAuth2Disqus.fromMap(response);
      }
      if (response['\$id'] == "amazon") {
        return models.OAuth2Amazon.fromMap(response);
      }
      if (response['\$id'] == "etsy") {
        return models.OAuth2Etsy.fromMap(response);
      }
      if (response['\$id'] == "facebook") {
        return models.OAuth2Facebook.fromMap(response);
      }
      if (response['\$id'] == "tradeshift") {
        return models.OAuth2Tradeshift.fromMap(response);
      }
      if (response['\$id'] == "tradeshiftBox") {
        return models.OAuth2Tradeshift.fromMap(response);
      }
      if (response['\$id'] == "paypal") {
        return models.OAuth2Paypal.fromMap(response);
      }
      if (response['\$id'] == "paypalSandbox") {
        return models.OAuth2Paypal.fromMap(response);
      }
      if (response['\$id'] == "gitlab") {
        return models.OAuth2Gitlab.fromMap(response);
      }
      if (response['\$id'] == "authentik") {
        return models.OAuth2Authentik.fromMap(response);
      }
      if (response['\$id'] == "auth0") {
        return models.OAuth2Auth0.fromMap(response);
      }
      if (response['\$id'] == "fusionauth") {
        return models.OAuth2FusionAuth.fromMap(response);
      }
      if (response['\$id'] == "keycloak") {
        return models.OAuth2Keycloak.fromMap(response);
      }
      if (response['\$id'] == "oidc") {
        return models.OAuth2Oidc.fromMap(response);
      }
      if (response['\$id'] == "apple") {
        return models.OAuth2Apple.fromMap(response);
      }
      if (response['\$id'] == "okta") {
        return models.OAuth2Okta.fromMap(response);
      }
      if (response['\$id'] == "kick") {
        return models.OAuth2Kick.fromMap(response);
      }
      if (response['\$id'] == "microsoft") {
        return models.OAuth2Microsoft.fromMap(response);
      }
      if (response['\$id'] == "tiktok") {
        return models.OAuth2TikTok.fromMap(response);
      }
      if (response['\$id'] == "kakao") {
        return models.OAuth2Kakao.fromMap(response);
      }
      if (response['\$id'] == "naver") {
        return models.OAuth2Naver.fromMap(response);
      }
      if (response['\$id'] == "vipps") {
        return models.OAuth2Vipps.fromMap(response);
      }
      if (response['\$id'] == "vippsSandbox") {
        return models.OAuth2Vipps.fromMap(response);
      }

      throw StateError(
        'Unable to match response to any expected response model.',
      );
    }();
  }

  /// Delete all passwords in the project, forcing every user to reset their
  /// password. Any password set before this request stops working for email and
  /// password sign-in immediately: signing in returns a
  /// `user_password_reset_required` error until the user sets a new password
  /// through password recovery, or until a new password is set for them with the
  /// Users API. Existing sessions are not affected; call the delete sessions
  /// endpoint to sign users out as well. Users without a password and API keys
  /// are not affected by this action.
  Future deletePasswords() async {
    final String apiPath = '/project/passwords';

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

  /// List the platforms and their configurations for the current project. A
  /// platform ID missing from this list may still be in use by another project.
  Future<models.PlatformList> listPlatforms({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/project/platforms';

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

    return models.PlatformList.fromMap(res.data);
  }

  /// Create a new Android platform for your project. Use this endpoint to
  /// register a new Android platform where your users will run your application
  /// which will interact with the Appwrite API.
  Future<models.PlatformAndroid> createAndroidPlatform({
    required String platformId,
    required String name,
    required String applicationId,
    List<String>? fingerprints,
  }) async {
    final String apiPath = '/project/platforms/android';

    final Map<String, dynamic> apiParams = {
      'platformId': platformId,
      'name': name,
      'applicationId': applicationId,
      if (fingerprints != null) 'fingerprints': fingerprints,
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

    return models.PlatformAndroid.fromMap(res.data);
  }

  /// Update an Android platform by its unique ID. Use this endpoint to update
  /// the platform's name, application ID or signing certificate fingerprints.
  Future<models.PlatformAndroid> updateAndroidPlatform({
    required String platformId,
    required String name,
    required String applicationId,
    List<String>? fingerprints,
  }) async {
    if (platformId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "platformId"',
      );
    }

    final String apiPath = '/project/platforms/android/{platformId}'.replaceAll(
      '{platformId}',
      _encodePath(platformId),
    );

    final Map<String, dynamic> apiParams = {
      'name': name,
      'applicationId': applicationId,
      if (fingerprints != null) 'fingerprints': fingerprints,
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

    return models.PlatformAndroid.fromMap(res.data);
  }

  /// Create a new Apple platform for your project. Use this endpoint to register
  /// a new Apple platform where your users will run your application which will
  /// interact with the Appwrite API.
  Future<models.PlatformApple> createApplePlatform({
    required String platformId,
    required String name,
    required String bundleIdentifier,
  }) async {
    final String apiPath = '/project/platforms/apple';

    final Map<String, dynamic> apiParams = {
      'platformId': platformId,
      'name': name,
      'bundleIdentifier': bundleIdentifier,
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

    return models.PlatformApple.fromMap(res.data);
  }

  /// Update an Apple platform by its unique ID. Use this endpoint to update the
  /// platform's name or bundle identifier.
  Future<models.PlatformApple> updateApplePlatform({
    required String platformId,
    required String name,
    required String bundleIdentifier,
  }) async {
    if (platformId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "platformId"',
      );
    }

    final String apiPath = '/project/platforms/apple/{platformId}'.replaceAll(
      '{platformId}',
      _encodePath(platformId),
    );

    final Map<String, dynamic> apiParams = {
      'name': name,
      'bundleIdentifier': bundleIdentifier,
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

    return models.PlatformApple.fromMap(res.data);
  }

  /// Create a new Linux platform for your project. Use this endpoint to register
  /// a new Linux platform where your users will run your application which will
  /// interact with the Appwrite API.
  Future<models.PlatformLinux> createLinuxPlatform({
    required String platformId,
    required String name,
    required String packageName,
  }) async {
    final String apiPath = '/project/platforms/linux';

    final Map<String, dynamic> apiParams = {
      'platformId': platformId,
      'name': name,
      'packageName': packageName,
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

    return models.PlatformLinux.fromMap(res.data);
  }

  /// Update a Linux platform by its unique ID. Use this endpoint to update the
  /// platform's name or package name.
  Future<models.PlatformLinux> updateLinuxPlatform({
    required String platformId,
    required String name,
    required String packageName,
  }) async {
    if (platformId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "platformId"',
      );
    }

    final String apiPath = '/project/platforms/linux/{platformId}'.replaceAll(
      '{platformId}',
      _encodePath(platformId),
    );

    final Map<String, dynamic> apiParams = {
      'name': name,
      'packageName': packageName,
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

    return models.PlatformLinux.fromMap(res.data);
  }

  /// Create a new web platform for your project. Use this endpoint to register a
  /// new platform where your users will run your application which will interact
  /// with the Appwrite API.
  Future<models.PlatformWeb> createWebPlatform({
    required String platformId,
    required String name,
    required String hostname,
  }) async {
    final String apiPath = '/project/platforms/web';

    final Map<String, dynamic> apiParams = {
      'platformId': platformId,
      'name': name,
      'hostname': hostname,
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

    return models.PlatformWeb.fromMap(res.data);
  }

  /// Update a web platform by its unique ID. Use this endpoint to update the
  /// platform's name or hostname.
  Future<models.PlatformWeb> updateWebPlatform({
    required String platformId,
    required String name,
    required String hostname,
  }) async {
    if (platformId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "platformId"',
      );
    }

    final String apiPath = '/project/platforms/web/{platformId}'.replaceAll(
      '{platformId}',
      _encodePath(platformId),
    );

    final Map<String, dynamic> apiParams = {
      'name': name,
      'hostname': hostname,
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

    return models.PlatformWeb.fromMap(res.data);
  }

  /// Create a new Windows platform for your project. Use this endpoint to
  /// register a new Windows platform where your users will run your application
  /// which will interact with the Appwrite API.
  Future<models.PlatformWindows> createWindowsPlatform({
    required String platformId,
    required String name,
    required String packageIdentifierName,
  }) async {
    final String apiPath = '/project/platforms/windows';

    final Map<String, dynamic> apiParams = {
      'platformId': platformId,
      'name': name,
      'packageIdentifierName': packageIdentifierName,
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

    return models.PlatformWindows.fromMap(res.data);
  }

  /// Update a Windows platform by its unique ID. Use this endpoint to update the
  /// platform's name or package identifier name.
  Future<models.PlatformWindows> updateWindowsPlatform({
    required String platformId,
    required String name,
    required String packageIdentifierName,
  }) async {
    if (platformId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "platformId"',
      );
    }

    final String apiPath = '/project/platforms/windows/{platformId}'.replaceAll(
      '{platformId}',
      _encodePath(platformId),
    );

    final Map<String, dynamic> apiParams = {
      'name': name,
      'packageIdentifierName': packageIdentifierName,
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

    return models.PlatformWindows.fromMap(res.data);
  }

  /// Get a platform by its unique ID. This endpoint returns the platform's
  /// details, including its name, type, and key configurations.
  Future<models.Model> getPlatform({
    required String platformId,
  }) async {
    if (platformId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "platformId"',
      );
    }

    final String apiPath = '/project/platforms/{platformId}'.replaceAll(
      '{platformId}',
      _encodePath(platformId),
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
      if (response['type'] == "web") {
        return models.PlatformWeb.fromMap(response);
      }
      if (response['type'] == "apple") {
        return models.PlatformApple.fromMap(response);
      }
      if (response['type'] == "android") {
        return models.PlatformAndroid.fromMap(response);
      }
      if (response['type'] == "windows") {
        return models.PlatformWindows.fromMap(response);
      }
      if (response['type'] == "linux") {
        return models.PlatformLinux.fromMap(response);
      }

      throw StateError(
        'Unable to match response to any expected response model.',
      );
    }();
  }

  /// Delete a platform by its unique ID. This endpoint removes the platform and
  /// all its configurations from the project.
  Future deletePlatform({
    required String platformId,
  }) async {
    if (platformId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "platformId"',
      );
    }

    final String apiPath = '/project/platforms/{platformId}'.replaceAll(
      '{platformId}',
      _encodePath(platformId),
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

  /// Get a list of all project policies and their current configuration.
  Future<models.PolicyList> listPolicies({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/project/policies';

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

    return models.PolicyList.fromMap(res.data);
  }

  /// Update whether account devices are enabled for the project. When enabled, a
  /// browser can create an account device that holds multiple sessions and
  /// switch between them. When disabled, account devices can no longer be
  /// created, so each browser is limited to a single active session.
  Future<models.Project> updateAccountDevicesPolicy({
    required bool enabled,
  }) async {
    final String apiPath = '/project/policies/account-devices';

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

    return models.Project.fromMap(res.data);
  }

  /// Configures if aliased emails such as subaddresses and emails with suffixes
  /// are denied during new users sign-ups and email updates.
  Future<models.Project> updateDenyAliasedEmailPolicy({
    required bool enabled,
  }) async {
    final String apiPath = '/project/policies/deny-aliased-email';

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

    return models.Project.fromMap(res.data);
  }

  /// Configures if only corporate email addresses (non-free and non-disposable
  /// domains) are allowed during new user sign-ups and email updates.
  Future<models.Project> updateDenyCorporateEmailPolicy({
    required bool enabled,
  }) async {
    final String apiPath = '/project/policies/deny-corporate-email';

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

    return models.Project.fromMap(res.data);
  }

  /// Configures if disposable emails from known temporary domains are denied
  /// during new users sign-ups and email updates.
  Future<models.Project> updateDenyDisposableEmailPolicy({
    required bool enabled,
  }) async {
    final String apiPath = '/project/policies/deny-disposable-email';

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

    return models.Project.fromMap(res.data);
  }

  /// Configures if emails from free providers such as Gmail or Yahoo are denied
  /// during new users sign-ups and email updates.
  Future<models.Project> updateDenyFreeEmailPolicy({
    required bool enabled,
  }) async {
    final String apiPath = '/project/policies/deny-free-email';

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

    return models.Project.fromMap(res.data);
  }

  /// Configures if guests, connections without a signed-in user, may subscribe
  /// to realtime channels. When enabled, a guest can still connect and sign in
  /// over the connection, but cannot subscribe until it does.
  Future<models.Project> updateDenyRealtimeGuestsPolicy({
    required bool enabled,
  }) async {
    final String apiPath = '/project/policies/deny-realtime-guests';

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

    return models.Project.fromMap(res.data);
  }

  /// Updating this policy allows you to control if team members can see other
  /// members information. When enabled, all team members can see ID, name,
  /// email, phone number, and MFA status of other members..
  Future<models.Project> updateMembershipPrivacyPolicy({
    bool? userId,
    bool? userEmail,
    bool? userPhone,
    bool? userName,
    bool? userMFA,
    bool? userAccessedAt,
  }) async {
    final String apiPath = '/project/policies/membership-privacy';

    final Map<String, dynamic> apiParams = {
      if (userId != null) 'userId': userId,
      if (userEmail != null) 'userEmail': userEmail,
      if (userPhone != null) 'userPhone': userPhone,
      if (userName != null) 'userName': userName,
      if (userMFA != null) 'userMFA': userMFA,
      if (userAccessedAt != null) 'userAccessedAt': userAccessedAt,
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

    return models.Project.fromMap(res.data);
  }

  /// Updating this policy allows you to control which factors users can use to
  /// complete an MFA challenge. Disabled factors cannot be used to create a
  /// challenge and are reported as unavailable when listing factors. The custom
  /// factor is disabled by default; enable it to deliver challenge codes through
  /// your own channel. Recovery codes always remain available as a fallback.
  Future<models.Project> updateMFAFactorsPolicy({
    bool? totp,
    bool? email,
    bool? phone,
    bool? custom,
  }) async {
    final String apiPath = '/project/policies/mfa-factors';

    final Map<String, dynamic> apiParams = {
      if (totp != null) 'totp': totp,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
      if (custom != null) 'custom': custom,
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

    return models.Project.fromMap(res.data);
  }

  /// Set the relying party ID passkeys are bound to: the domain of your
  /// application. Passkeys work on the project's web platforms on that domain or
  /// its subdomains, and on the domain itself for Apple apps. A localhost web
  /// platform enables passkeys for local development without a relying party ID.
  /// The relying party ID cannot change while users have passkeys, and any
  /// change invalidates ceremonies in progress.
  Future<models.Project> updatePasskeyPolicy({
    required String rpId,
  }) async {
    final String apiPath = '/project/policies/passkey';

    final Map<String, dynamic> apiParams = {
      'rpId': rpId,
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

    return models.Project.fromMap(res.data);
  }

  /// Updating this policy allows you to control if new passwords are checked
  /// against most common passwords dictionary. When enabled, and user changes
  /// their password, password must not be contained in the dictionary.
  ///
  /// Custom denyList entries use case-sensitive equality and apply only while
  /// this policy is enabled. Omit denyList or pass null to preserve it, pass an
  /// array to replace it, or pass [] to clear it. Entries are stored without
  /// trimming or deduplication. Existing passwords remain valid for sign-in and
  /// password confirmation. The combined serialized project authentication
  /// configuration must fit within 16,384 characters, even when each list meets
  /// its entry limits.
  Future<models.Project> updatePasswordDictionaryPolicy({
    required bool enabled,
    List<String>? denyList,
  }) async {
    final String apiPath = '/project/policies/password-dictionary';

    final Map<String, dynamic> apiParams = {
      'enabled': enabled,
      if (denyList != null) 'denyList': denyList,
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

    return models.Project.fromMap(res.data);
  }

  /// Updates one of password strength policies. Based on total length
  /// configured, previous password hashes are stored, and users cannot choose a
  /// new password that is already stored in the passwird history list, when
  /// updating an user password, or setting new one through password recovery.
  ///
  /// Keep in mind, while password history policy is disabled, the history is not
  /// being stored. Enabling the policy will not have any history on existing
  /// users, and it will only start to collect and enforce the policy on password
  /// changes since the policy is enabled.
  Future<models.Project> updatePasswordHistoryPolicy({
    required int? total,
  }) async {
    final String apiPath = '/project/policies/password-history';

    final Map<String, dynamic> apiParams = {
      'total': total,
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

    return models.Project.fromMap(res.data);
  }

  /// Updating this policy allows you to control if password strength is checked
  /// against personal data. When enabled, and user sets or changes their
  /// password, the password must not contain user ID, name, email or phone
  /// number.
  ///
  /// Custom denyList entries use case-insensitive substring matching and apply
  /// only while this policy is enabled. Omit denyList or pass null to preserve
  /// it, pass an array to replace it, or pass [] to clear it. Entries are stored
  /// without trimming or deduplication. Existing passwords remain valid for
  /// sign-in and password confirmation. The combined serialized project
  /// authentication configuration must fit within 16,384 characters, even when
  /// each list meets its entry limits.
  /// Password recovery also checks the recovered user profile, closing the
  /// previous gap in profile-based personal-data validation.
  Future<models.Project> updatePasswordPersonalDataPolicy({
    required bool enabled,
    List<String>? denyList,
  }) async {
    final String apiPath = '/project/policies/password-personal-data';

    final Map<String, dynamic> apiParams = {
      'enabled': enabled,
      if (denyList != null) 'denyList': denyList,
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

    return models.Project.fromMap(res.data);
  }

  /// Updating this policy allows you to control if passwords are checked against
  /// the Have I Been Pwned breach database. When enabled, every password a user
  /// signs up, signs in or resets with is checked and the result is recorded on
  /// the user as `passwordPwned`. On its own the policy only records. Enable
  /// `users` to reject a breached password when a user signs up or sets a new
  /// password, and `sessions` to refuse a sign-in with a breached password until
  /// it is reset. Only the first five characters of the password hash are ever
  /// shared with the service. Options left out keep their current value.
  Future<models.Project> updatePasswordPwnedPolicy({
    bool? enabled,
    bool? sessions,
    bool? users,
  }) async {
    final String apiPath = '/project/policies/password-pwned';

    final Map<String, dynamic> apiParams = {
      if (enabled != null) 'enabled': enabled,
      if (sessions != null) 'sessions': sessions,
      if (users != null) 'users': users,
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

    return models.Project.fromMap(res.data);
  }

  /// Require a password reset when an email/password sign-in uses a password
  /// older than the configured maximum age. Options left out keep their current
  /// value.
  Future<models.Project> updatePasswordRotationPolicy({
    bool? enabled,
    int? maxAge,
  }) async {
    final String apiPath = '/project/policies/password-rotation';

    final Map<String, dynamic> apiParams = {
      if (enabled != null) 'enabled': enabled,
      if (maxAge != null) 'maxAge': maxAge,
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

    return models.Project.fromMap(res.data);
  }

  /// Update the password strength requirements for users in the project.
  Future<models.PolicyPasswordStrength> updatePasswordStrengthPolicy({
    int? min,
    bool? uppercase,
    bool? lowercase,
    bool? number,
    bool? symbols,
  }) async {
    final String apiPath = '/project/policies/password-strength';

    final Map<String, dynamic> apiParams = {
      if (min != null) 'min': min,
      if (uppercase != null) 'uppercase': uppercase,
      if (lowercase != null) 'lowercase': lowercase,
      if (number != null) 'number': number,
      if (symbols != null) 'symbols': symbols,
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

    return models.PolicyPasswordStrength.fromMap(res.data);
  }

  /// Updating this policy allows you to control if email alert is sent upon
  /// session creation. When enabled, and user signs into their account, they
  /// will be sent an email notification. There is an exception, the first
  /// session after a new sign up does not trigger an alert, even if the policy
  /// is enabled.
  Future<models.Project> updateSessionAlertPolicy({
    required bool enabled,
  }) async {
    final String apiPath = '/project/policies/session-alert';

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

    return models.Project.fromMap(res.data);
  }

  /// Update maximum duration how long sessions created within a project should
  /// stay active for.
  Future<models.Project> updateSessionDurationPolicy({
    required int duration,
  }) async {
    final String apiPath = '/project/policies/session-duration';

    final Map<String, dynamic> apiParams = {
      'duration': duration,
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

    return models.Project.fromMap(res.data);
  }

  /// Updating this policy allows you to control if existing sessions should be
  /// invalidated when a password of a user is changed. When enabled, and user
  /// changes their password, they will be logged out of all their devices.
  Future<models.Project> updateSessionInvalidationPolicy({
    required bool enabled,
  }) async {
    final String apiPath = '/project/policies/session-invalidation';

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

    return models.Project.fromMap(res.data);
  }

  /// Update the maximum number of sessions allowed per user. When the limit is
  /// hit, the oldest session will be deleted to make room for new one.
  Future<models.Project> updateSessionLimitPolicy({
    required int total,
  }) async {
    final String apiPath = '/project/policies/session-limit';

    final Map<String, dynamic> apiParams = {
      'total': total,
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

    return models.Project.fromMap(res.data);
  }

  /// Update the maximum number of users in the project. When the limit is hit or
  /// amount of existing users already exceeded the limit, all users remain
  /// active, but new user sign up will be prohibited.
  Future<models.Project> updateUserLimitPolicy({
    required int? total,
  }) async {
    final String apiPath = '/project/policies/user-limit';

    final Map<String, dynamic> apiParams = {
      'total': total,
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

    return models.Project.fromMap(res.data);
  }

  /// Get a policy by its unique ID. This endpoint returns the current
  /// configuration for the requested project policy.
  Future<models.Model> getPolicy({
    required enums.ProjectPolicyId policyId,
  }) async {
    final String apiPath = '/project/policies/{policyId}'.replaceAll(
      '{policyId}',
      _encodePath(policyId.value),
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
      if (response['\$id'] == "password-dictionary") {
        return models.PolicyPasswordDictionary.fromMap(response);
      }
      if (response['\$id'] == "password-history") {
        return models.PolicyPasswordHistory.fromMap(response);
      }
      if (response['\$id'] == "password-strength") {
        return models.PolicyPasswordStrength.fromMap(response);
      }
      if (response['\$id'] == "password-personal-data") {
        return models.PolicyPasswordPersonalData.fromMap(response);
      }
      if (response['\$id'] == "password-pwned") {
        return models.PolicyPasswordPwned.fromMap(response);
      }
      if (response['\$id'] == "password-rotation") {
        return models.PolicyPasswordRotation.fromMap(response);
      }
      if (response['\$id'] == "session-alert") {
        return models.PolicySessionAlert.fromMap(response);
      }
      if (response['\$id'] == "session-duration") {
        return models.PolicySessionDuration.fromMap(response);
      }
      if (response['\$id'] == "session-invalidation") {
        return models.PolicySessionInvalidation.fromMap(response);
      }
      if (response['\$id'] == "session-limit") {
        return models.PolicySessionLimit.fromMap(response);
      }
      if (response['\$id'] == "user-limit") {
        return models.PolicyUserLimit.fromMap(response);
      }
      if (response['\$id'] == "membership-privacy") {
        return models.PolicyMembershipPrivacy.fromMap(response);
      }
      if (response['\$id'] == "mfa-factors") {
        return models.PolicyMfaFactors.fromMap(response);
      }
      if (response['\$id'] == "deny-aliased-email") {
        return models.PolicyDenyAliasedEmail.fromMap(response);
      }
      if (response['\$id'] == "deny-disposable-email") {
        return models.PolicyDenyDisposableEmail.fromMap(response);
      }
      if (response['\$id'] == "deny-free-email") {
        return models.PolicyDenyFreeEmail.fromMap(response);
      }
      if (response['\$id'] == "deny-corporate-email") {
        return models.PolicyDenyCorporateEmail.fromMap(response);
      }
      if (response['\$id'] == "deny-realtime-guests") {
        return models.PolicyDenyRealtimeGuests.fromMap(response);
      }
      if (response['\$id'] == "passkey") {
        return models.PolicyPasskey.fromMap(response);
      }
      if (response['\$id'] == "account-devices") {
        return models.PolicyAccountDevices.fromMap(response);
      }
      if (response['\$id'] == "ai-data") {
        return models.PolicyAiData.fromMap(response);
      }

      throw StateError(
        'Unable to match response to any expected response model.',
      );
    }();
  }

  /// Get the project preferences. Preferences are a key-value object stored on
  /// the project for anyone working on it.
  Future<models.Preferences> getPrefs() async {
    final String apiPath = '/project/prefs';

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

    return models.Preferences.fromMap(res.data);
  }

  /// Update the project preferences. The object you pass is stored as is and
  /// replaces any previous value. The maximum allowed prefs size is 64kB and
  /// throws an error if exceeded.
  Future<models.Preferences> updatePrefs({
    required Map prefs,
  }) async {
    final String apiPath = '/project/prefs';

    final Map<String, dynamic> apiParams = {
      'prefs': prefs,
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

    return models.Preferences.fromMap(res.data);
  }

  /// Update properties of a specific protocol. Use this endpoint to enable or
  /// disable a protocol in your project.
  Future<models.Project> updateProtocol({
    required enums.ProjectProtocolId protocolId,
    required bool enabled,
  }) async {
    final String apiPath = '/project/protocols/{protocolId}'.replaceAll(
      '{protocolId}',
      _encodePath(protocolId.value),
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

    return models.Project.fromMap(res.data);
  }

  /// Update properties of a specific service. Use this endpoint to enable or
  /// disable a service in your project.
  Future<models.Project> updateService({
    required enums.ProjectServiceId serviceId,
    required bool enabled,
  }) async {
    final String apiPath = '/project/services/{serviceId}'.replaceAll(
      '{serviceId}',
      _encodePath(serviceId.value),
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

    return models.Project.fromMap(res.data);
  }

  /// Delete all sessions in the project. Any session created before this request
  /// will be invalidated immediately: users will be signed out of every active
  /// client (web, mobile, server SDKs, JWTs), and will be able to sign in again
  /// afterwards. API keys are not affected by this action.
  Future deleteSessions() async {
    final String apiPath = '/project/sessions';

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

  /// Update the SMTP configuration for your project. Use this endpoint to
  /// configure your project's SMTP provider with your custom settings for
  /// sending transactional emails.
  Future<models.Project> updateSMTP({
    String? host,
    int? port,
    String? username,
    String? password,
    String? senderEmail,
    String? senderName,
    String? replyToEmail,
    String? replyToName,
    enums.ProjectSMTPSecure? secure,
    bool? enabled,
  }) async {
    final String apiPath = '/project/smtp';

    final Map<String, dynamic> apiParams = {
      if (host != null) 'host': host,
      if (port != null) 'port': port,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (senderEmail != null) 'senderEmail': senderEmail,
      if (senderName != null) 'senderName': senderName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (secure != null) 'secure': secure?.value,
      if (enabled != null) 'enabled': enabled,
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

    return models.Project.fromMap(res.data);
  }

  /// Send a test email to verify SMTP configuration.
  Future createSMTPTest({
    required List<String> emails,
  }) async {
    final String apiPath = '/project/smtp/tests';

    final Map<String, dynamic> apiParams = {
      'emails': emails,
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

    return res.data;
  }

  /// Get a list of all custom email templates configured for the project. This
  /// endpoint returns an array of all configured email templates and their
  /// locales.
  Future<models.EmailTemplateList> listEmailTemplates({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/project/templates/email';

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

    return models.EmailTemplateList.fromMap(res.data);
  }

  /// Update a custom email template for the specified locale and type. Use this
  /// endpoint to modify the content of your email templates.
  Future<models.EmailTemplate> updateEmailTemplate({
    required enums.ProjectEmailTemplateId templateId,
    enums.ProjectEmailTemplateLocale? locale,
    String? subject,
    String? message,
    String? senderName,
    String? senderEmail,
    String? replyToEmail,
    String? replyToName,
  }) async {
    final String apiPath = '/project/templates/email';

    final Map<String, dynamic> apiParams = {
      'templateId': templateId.value,
      if (locale != null) 'locale': locale?.value,
      if (subject != null) 'subject': subject,
      if (message != null) 'message': message,
      if (senderName != null) 'senderName': senderName,
      if (senderEmail != null) 'senderEmail': senderEmail,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
      if (replyToName != null) 'replyToName': replyToName,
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

    return models.EmailTemplate.fromMap(res.data);
  }

  /// Get a custom email template for the specified locale and type. This
  /// endpoint returns the template content, subject, and other configuration
  /// details.
  Future<models.EmailTemplate> getEmailTemplate({
    required enums.ProjectEmailTemplateId templateId,
    enums.ProjectEmailTemplateLocale? locale,
  }) async {
    final String apiPath = '/project/templates/email/{templateId}'.replaceAll(
      '{templateId}',
      _encodePath(templateId.value),
    );

    final Map<String, dynamic> apiParams = {
      if (locale != null) 'locale': locale?.value,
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

    return models.EmailTemplate.fromMap(res.data);
  }

  /// Get a list of all project environment variables.
  Future<models.VariableList> listVariables({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/project/variables';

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

  /// Create a new project environment variable. These variables can be accessed
  /// by all functions and sites in the project.
  Future<models.Variable> createVariable({
    required String variableId,
    required String key,
    required String value,
    bool? secret,
    String? description,
  }) async {
    final String apiPath = '/project/variables';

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
    required String variableId,
  }) async {
    if (variableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "variableId"',
      );
    }

    final String apiPath = '/project/variables/{variableId}'.replaceAll(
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
    required String variableId,
    String? key,
    String? value,
    bool? secret,
    String? description,
  }) async {
    if (variableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "variableId"',
      );
    }

    final String apiPath = '/project/variables/{variableId}'.replaceAll(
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
    required String variableId,
  }) async {
    if (variableId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "variableId"',
      );
    }

    final String apiPath = '/project/variables/{variableId}'.replaceAll(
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

  /// Get a list of video profiles in the current project (`GET
  /// /v1/project/videos/profiles`). Every profile is returned regardless of
  /// codec. Filter with `queries`, for example `Query.equal('codec', ['h264'])`
  /// for one encode ladder, or on `name`, `width`, `height`, `videoBitRate` and
  /// `audioBitRate`. Search with `Query.search()` on the `search` attribute.
  Future<models.VideoProfileList> listVideoProfiles({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/project/videos/profiles';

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

    return models.VideoProfileList.fromMap(res.data);
  }

  /// Create a video profile (`POST /v1/project/videos/profiles`) describing an
  /// encoding target: output dimensions, video/audio bitrates, and encode codec.
  /// Only codecs enabled on this instance are accepted; the default is `h264`. A
  /// disabled codec is rejected. Creating a profile with the same width, height,
  /// bitrates, and codec fails with `video_profile_already_exists`. Bitrates are
  /// in bits per second and must be multiples of 1000. Renditions are encoded
  /// against a profile.
  Future<models.VideoProfile> createVideoProfile({
    required String profileId,
    required String name,
    required int videoBitRate,
    required int audioBitRate,
    required int width,
    required int height,
    enums.VideoCodecId? codec,
  }) async {
    final String apiPath = '/project/videos/profiles';

    final Map<String, dynamic> apiParams = {
      'profileId': profileId,
      'name': name,
      'videoBitRate': videoBitRate,
      'audioBitRate': audioBitRate,
      'width': width,
      'height': height,
      if (codec != null) 'codec': codec?.value,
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

    return models.VideoProfile.fromMap(res.data);
  }

  /// Get a video profile by its unique ID (`GET
  /// /v1/project/videos/profiles/:profileId`).
  Future<models.VideoProfile> getVideoProfile({
    required String profileId,
  }) async {
    if (profileId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "profileId"',
      );
    }

    final String apiPath = '/project/videos/profiles/{profileId}'.replaceAll(
      '{profileId}',
      _encodePath(profileId),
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

    return models.VideoProfile.fromMap(res.data);
  }

  /// Update a video profile by its unique ID (`PATCH
  /// /v1/project/videos/profiles/:profileId`). Existing renditions are not
  /// re-encoded. Changing the profile onto the same width, height, bitrates, and
  /// codec as another profile fails with `video_profile_already_exists`.
  Future<models.VideoProfile> updateVideoProfile({
    required String profileId,
    String? name,
    int? videoBitRate,
    int? audioBitRate,
    int? width,
    int? height,
  }) async {
    if (profileId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "profileId"',
      );
    }

    final String apiPath = '/project/videos/profiles/{profileId}'.replaceAll(
      '{profileId}',
      _encodePath(profileId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (videoBitRate != null) 'videoBitRate': videoBitRate,
      if (audioBitRate != null) 'audioBitRate': audioBitRate,
      if (width != null) 'width': width,
      if (height != null) 'height': height,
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

    return models.VideoProfile.fromMap(res.data);
  }

  /// Delete a video profile by its unique ID (`DELETE
  /// /v1/project/videos/profiles/:profileId`). Renditions already encoded
  /// against it are left in place.
  Future deleteVideoProfile({
    required String profileId,
  }) async {
    if (profileId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "profileId"',
      );
    }

    final String apiPath = '/project/videos/profiles/{profileId}'.replaceAll(
      '{profileId}',
      _encodePath(profileId),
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
