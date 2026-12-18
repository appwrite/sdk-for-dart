part of '../dart_appwrite.dart';

/// The Teams service allows you to group users of your project and to enable
/// them to share read and write access to your project resources
class Teams extends Service {
  Teams(super.client);

  /// Get a list of all the teams in which the current user is a member. You can
  /// use the parameters to filter your results.
  Future<models.TeamList> list({
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    final String apiPath = '/teams';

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

    return models.TeamList.fromMap(res.data);
  }

  /// Create a new team. The user who creates the team will automatically be
  /// assigned as the owner of the team. Only the users with the owner role can
  /// invite new members, add new owners and delete or update the team.
  Future<models.Team> create({
    required String teamId,
    required String name,
    List<String>? roles,
  }) async {
    final String apiPath = '/teams';

    final Map<String, dynamic> apiParams = {
      'teamId': teamId,
      'name': name,
      if (roles != null) 'roles': roles,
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

    return models.Team.fromMap(res.data);
  }

  /// Get a team by its ID. All team members have read access for this resource.
  Future<models.Team> get({
    required String teamId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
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

    return models.Team.fromMap(res.data);
  }

  /// Update the team's name by its unique ID.
  Future<models.Team> updateName({
    required String teamId,
    required String name,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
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
      HttpMethod.put,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Team.fromMap(res.data);
  }

  /// Delete a team using its ID. Only team members with the owner role can
  /// delete the team.
  Future delete({
    required String teamId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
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

  /// List app installations on a team. Any team member can read installations.
  Future<models.AppInstallationList> listInstallations({
    required String teamId,
    List<String>? queries,
    bool? total,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}/installations'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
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

    return models.AppInstallationList.fromMap(res.data);
  }

  /// Install an app on a team. When authenticated as a user, only team members
  /// with the owner role can install apps. Requests using an API key or in admin
  /// mode can install apps on any team. The installation is granted the scopes
  /// the app currently requests.
  Future<models.AppInstallation> createInstallation({
    required String teamId,
    required String appId,
    String? authorizationDetails,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}/installations'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
    );

    final Map<String, dynamic> apiParams = {
      'appId': appId,
      if (authorizationDetails != null)
        'authorizationDetails': authorizationDetails,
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

    return models.AppInstallation.fromMap(res.data);
  }

  /// Get an app installation on a team by its unique ID. Any team member can
  /// read installations.
  Future<models.AppInstallation> getInstallation({
    required String teamId,
    required String installationId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (installationId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "installationId"',
      );
    }

    final String apiPath = '/teams/{teamId}/installations/{installationId}'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{installationId}',
          _encodePath(installationId),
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

    return models.AppInstallation.fromMap(res.data);
  }

  /// Update an app installation on a team. Only team members with the owner role
  /// can update installations. The installation's granted scopes are refreshed
  /// to the scopes the app currently requests; previously issued installation
  /// access tokens are revoked.
  Future<models.AppInstallation> updateInstallation({
    required String teamId,
    required String installationId,
    String? authorizationDetails,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (installationId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "installationId"',
      );
    }

    final String apiPath = '/teams/{teamId}/installations/{installationId}'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{installationId}',
          _encodePath(installationId),
        );

    final Map<String, dynamic> apiParams = {
      if (authorizationDetails != null)
        'authorizationDetails': authorizationDetails,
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

    return models.AppInstallation.fromMap(res.data);
  }

  /// Uninstall an app from a team by its installation ID. Only team members with
  /// the owner role can remove installations. Previously issued installation
  /// access tokens are revoked.
  Future deleteInstallation({
    required String teamId,
    required String installationId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (installationId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "installationId"',
      );
    }

    final String apiPath = '/teams/{teamId}/installations/{installationId}'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{installationId}',
          _encodePath(installationId),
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

  /// Use this endpoint to list a team's members using the team's ID. All team
  /// members have read access to this endpoint. Hide sensitive attributes from
  /// the response by toggling membership privacy in the Console.
  Future<models.MembershipList> listMemberships({
    required String teamId,
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}/memberships'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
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

    return models.MembershipList.fromMap(res.data);
  }

  /// Invite a new member to join your team. Provide an ID for existing users, or
  /// invite unregistered users using an email or phone number. If initiated from
  /// a Client SDK, Appwrite will send an email or sms with a link to join the
  /// team to the invited user, and an account will be created for them if one
  /// doesn't exist. If initiated from a Server SDK, the new member will be added
  /// automatically to the team.
  ///
  /// You only need to provide one of a user ID, email, or phone number. Appwrite
  /// will prioritize accepting the user ID > email > phone number if you provide
  /// more than one of these parameters.
  ///
  /// Use the `url` parameter to redirect the user from the invitation email to
  /// your app. After the user is redirected, use the [Update Team Membership
  /// Status](https://appwrite.io/docs/references/cloud/client-web/teams#updateMembershipStatus)
  /// endpoint to allow the user to accept the invitation to the team.
  ///
  /// Please note that to avoid a [Redirect
  /// Attack](https://github.com/OWASP/CheatSheetSeries/blob/master/cheatsheets/Unvalidated_Redirects_and_Forwards_Cheat_Sheet.md)
  /// Appwrite will accept the only redirect URLs under the domains you have
  /// added as a platform on the Appwrite Console.
  Future<models.Membership> createMembership({
    required String teamId,
    required List<String> roles,
    String? email,
    String? userId,
    String? phone,
    String? url,
    String? name,
    String? membershipId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}/memberships'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
    );

    final Map<String, dynamic> apiParams = {
      if (email != null) 'email': email,
      if (userId != null) 'userId': userId,
      if (phone != null) 'phone': phone,
      'roles': roles,
      if (url != null) 'url': url,
      if (name != null) 'name': name,
      if (membershipId != null) 'membershipId': membershipId,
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

    return models.Membership.fromMap(res.data);
  }

  /// Get a team member by the membership unique id. All team members have read
  /// access for this resource. Hide sensitive attributes from the response by
  /// toggling membership privacy in the Console.
  Future<models.Membership> getMembership({
    required String teamId,
    required String membershipId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (membershipId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "membershipId"',
      );
    }

    final String apiPath = '/teams/{teamId}/memberships/{membershipId}'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{membershipId}',
          _encodePath(membershipId),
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

    return models.Membership.fromMap(res.data);
  }

  /// Modify the roles of a team member. Only team members with the owner role
  /// have access to this endpoint. Learn more about [roles and
  /// permissions](https://appwrite.io/docs/permissions).
  Future<models.Membership> updateMembership({
    required String teamId,
    required String membershipId,
    required List<String> roles,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (membershipId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "membershipId"',
      );
    }

    final String apiPath = '/teams/{teamId}/memberships/{membershipId}'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{membershipId}',
          _encodePath(membershipId),
        );

    final Map<String, dynamic> apiParams = {
      'roles': roles,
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

    return models.Membership.fromMap(res.data);
  }

  /// This endpoint allows a user to leave a team or for a team owner to delete
  /// the membership of any other team member. You can also use this endpoint to
  /// delete a user membership even if it is not accepted.
  Future deleteMembership({
    required String teamId,
    required String membershipId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (membershipId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "membershipId"',
      );
    }

    final String apiPath = '/teams/{teamId}/memberships/{membershipId}'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{membershipId}',
          _encodePath(membershipId),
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

  /// Use this endpoint to allow a user to accept an invitation to join a team
  /// after being redirected back to your app from the invitation email received
  /// by the user.
  ///
  /// If the request is successful, a session for the user is automatically
  /// created.
  Future<models.Membership> updateMembershipStatus({
    required String teamId,
    required String membershipId,
    required String userId,
    required String secret,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (membershipId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "membershipId"',
      );
    }

    final String apiPath = '/teams/{teamId}/memberships/{membershipId}/status'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{membershipId}',
          _encodePath(membershipId),
        );

    final Map<String, dynamic> apiParams = {
      'userId': userId,
      'secret': secret,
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

    return models.Membership.fromMap(res.data);
  }

  /// Get the team's shared preferences by its unique ID. If a preference doesn't
  /// need to be shared by all team members, prefer storing them in [user
  /// preferences](https://appwrite.io/docs/references/cloud/client-web/account#getPrefs).
  Future<models.Preferences> getPrefs({
    required String teamId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}/prefs'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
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

    return models.Preferences.fromMap(res.data);
  }

  /// Update the team's preferences by its unique ID. The object you pass is
  /// stored as is and replaces any previous value. The maximum allowed prefs
  /// size is 64kB and throws an error if exceeded.
  Future<models.Preferences> updatePrefs({
    required String teamId,
    required Map prefs,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}/prefs'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
    );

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

  /// List the domains a team claimed for single sign-on, with their verification
  /// status and the TXT record that proves each one.
  Future<models.SsoDomainList> listSSODomains({
    required String teamId,
    List<String>? queries,
    bool? total,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}/sso/domains'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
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

    return models.SsoDomainList.fromMap(res.data);
  }

  /// Claim a domain for the team's single sign-on. Prove the team owns it by
  /// adding the TXT record the response names (`recordName` holding
  /// `recordValue`), then verify it with `updateSSODomainStatus`. The team's
  /// identity providers sign in only emails on its verified domains.
  Future<models.SsoDomain> createSSODomain({
    required String teamId,
    required String domain,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}/sso/domains'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
    );

    final Map<String, dynamic> apiParams = {
      'domain': domain,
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

    return models.SsoDomain.fromMap(res.data);
  }

  /// Get one of a team's SSO domains, with its verification status and the TXT
  /// record that proves it.
  Future<models.SsoDomain> getSSODomain({
    required String teamId,
    required String domainId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (domainId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "domainId"',
      );
    }

    final String apiPath = '/teams/{teamId}/sso/domains/{domainId}'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{domainId}',
          _encodePath(domainId),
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

    return models.SsoDomain.fromMap(res.data);
  }

  /// Release one of a team's SSO domains. The team's identity providers stop
  /// signing in emails on it; people who already joined stay members.
  Future deleteSSODomain({
    required String teamId,
    required String domainId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (domainId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "domainId"',
      );
    }

    final String apiPath = '/teams/{teamId}/sso/domains/{domainId}'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{domainId}',
          _encodePath(domainId),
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

  /// Verify a team's SSO domain: checks the TXT record the domain names
  /// (`recordName` holding `recordValue`), and marks the domain verified when it
  /// is there.
  Future<models.SsoDomain> updateSSODomainStatus({
    required String teamId,
    required String domainId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (domainId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "domainId"',
      );
    }

    final String apiPath = '/teams/{teamId}/sso/domains/{domainId}/status'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{domainId}',
          _encodePath(domainId),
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

    return models.SsoDomain.fromMap(res.data);
  }

  /// List the team's identity providers for single sign-on. Client secrets are
  /// never returned.
  Future<models.SsoProviderList> listSSOProviders({
    required String teamId,
    List<String>? queries,
    bool? total,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}/sso/providers'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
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

    return models.SsoProviderList.fromMap(res.data);
  }

  /// Connect an OpenID Connect identity provider to the team for single sign-on.
  /// People with an email on one of the team's verified SSO domains sign in
  /// through it and join the team with its roles. Pass the discovery URL; the
  /// authorization, token and user info URLs override what it publishes. Only
  /// team owners can connect identity providers.
  Future<models.SsoProvider> createOidcSsoProvider({
    required String teamId,
    required String name,
    required List<String> roles,
    required String clientId,
    required String clientSecret,
    String? wellKnownURL,
    String? authorizationURL,
    String? tokenURL,
    String? userInfoURL,
    bool? enabled,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}/sso/providers/oidc'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
    );

    final Map<String, dynamic> apiParams = {
      'name': name,
      'roles': roles,
      'clientId': clientId,
      'clientSecret': clientSecret,
      if (wellKnownURL != null) 'wellKnownURL': wellKnownURL,
      if (authorizationURL != null) 'authorizationURL': authorizationURL,
      if (tokenURL != null) 'tokenURL': tokenURL,
      if (userInfoURL != null) 'userInfoURL': userInfoURL,
      if (enabled != null) 'enabled': enabled,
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

    return models.SsoProvider.fromMap(res.data);
  }

  /// Update one of the team's OpenID Connect identity providers. Omit the client
  /// secret to keep the stored one. Only team owners can change identity
  /// providers.
  Future<models.SsoProvider> updateOidcSsoProvider({
    required String teamId,
    required String providerId,
    required String name,
    required List<String> roles,
    required String clientId,
    String? clientSecret,
    String? wellKnownURL,
    String? authorizationURL,
    String? tokenURL,
    String? userInfoURL,
    bool? enabled,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/teams/{teamId}/sso/providers/oidc/{providerId}'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{providerId}',
          _encodePath(providerId),
        );

    final Map<String, dynamic> apiParams = {
      'name': name,
      'roles': roles,
      'clientId': clientId,
      if (clientSecret != null) 'clientSecret': clientSecret,
      if (wellKnownURL != null) 'wellKnownURL': wellKnownURL,
      if (authorizationURL != null) 'authorizationURL': authorizationURL,
      if (tokenURL != null) 'tokenURL': tokenURL,
      if (userInfoURL != null) 'userInfoURL': userInfoURL,
      if (enabled != null) 'enabled': enabled,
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

    return models.SsoProvider.fromMap(res.data);
  }

  /// Get one of the team's identity providers for single sign-on. The client
  /// secret is never returned.
  Future<models.SsoProvider> getSSOProvider({
    required String teamId,
    required String providerId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/teams/{teamId}/sso/providers/{providerId}'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{providerId}',
          _encodePath(providerId),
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

    return models.SsoProvider.fromMap(res.data);
  }

  /// Disconnect one of the team's identity providers. People who joined through
  /// it stay members.
  Future deleteSSOProvider({
    required String teamId,
    required String providerId,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/teams/{teamId}/sso/providers/{providerId}'
        .replaceAll(
          '{teamId}',
          _encodePath(teamId),
        )
        .replaceAll(
          '{providerId}',
          _encodePath(providerId),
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

  /// Require single sign-on for a team, or stop requiring it. While required,
  /// members with an email on the team's verified domains can reach the team
  /// only on a session from single sign-on. Owners are never required: they can
  /// always sign in with any method, so a broken identity provider cannot lock
  /// the team out. Requiring it needs a verified domain and an enabled identity
  /// provider.
  Future<models.Team> updateSSORequired({
    required String teamId,
    required bool xrequired,
  }) async {
    if (teamId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "teamId"',
      );
    }

    final String apiPath = '/teams/{teamId}/sso/required'.replaceAll(
      '{teamId}',
      _encodePath(teamId),
    );

    final Map<String, dynamic> apiParams = {
      'required': xrequired,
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

    return models.Team.fromMap(res.data);
  }
}
