import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:dart_appwrite/models.dart' as models;
import 'package:dart_appwrite/enums.dart' as enums;
import 'package:dart_appwrite/src/enums.dart';
import 'package:dart_appwrite/src/response.dart';
import 'dart:typed_data';
import 'package:dart_appwrite/dart_appwrite.dart';

class MockClient extends Mock implements Client {
  Map<String, String> config = {'project': 'testproject'};
  String endPoint = 'https://localhost/v1';

  @override
  Future<Response> call(
    HttpMethod? method, {
    String? path = '',
    Map<String, String>? headers = const {},
    Map<String, dynamic>? params = const {},
    ResponseType? responseType,
  }) async {
    return super.noSuchMethod(
      Invocation.method(#call, [method], {
        #path: path,
        #headers: headers,
        #params: params,
        #responseType: responseType,
      }),
      returnValue: Response(),
    );
  }

  @override
  Stream<StreamEvent> stream(
    HttpMethod? method, {
    String? path = '',
    Map<String, String>? headers = const {},
    Map<String, dynamic>? params = const {},
  }) {
    return super.noSuchMethod(
      Invocation.method(#stream, [method], {
        #path: path,
        #headers: headers,
        #params: params,
      }),
      returnValue: Stream<StreamEvent>.empty(),
    );
  }

  @override
  Future<String?> webAuth(Uri? url) async {
    return super.noSuchMethod(
      Invocation.method(#webAuth, [url]),
      returnValue: 'done',
    );
  }

  @override
  Future<Response> chunkedUpload({
    String? path,
    Map<String, dynamic>? params,
    String? paramName,
    String? idParamName,
    Map<String, String>? headers,
    Function(UploadProgress)? onProgress,
    ResponseType? responseType,
    HttpMethod? method = HttpMethod.post,
  }) async {
    return super.noSuchMethod(
      Invocation.method(#chunkedUpload, [], {
        #path: path,
        #params: params,
        #paramName: paramName,
        #idParamName: idParamName,
        #headers: headers,
        #method: method,
      }),
      returnValue: Response(data: {}),
    );
  }
}

void main() {
  group('Organization test', () {
    late MockClient client;
    late Organization organization;

    setUp(() {
      client = MockClient();
      organization = Organization(client);
    });

    test('test method get()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'name': "VIP",
        'total': 7,
        'prefs': <String, dynamic>{},
        'budgetAlerts': [],
        'budgetNotify': [],
        'budgetCritical': [],
        'reviewCreditsOverage': true,
        'billingPlan': "tier-1",
        'billingPlanId': "tier-1",
        'billingPlanDetails': <String, dynamic>{
          '\$id': "tier-0",
          'name': "Hobby",
          'desc': "Hobby plan",
          'order': 0,
          'price': 25,
          'trial': 14,
          'bandwidth': 25,
          'storage': 25,
          'imageTransformations': 100,
          'screenshotsGenerated': 50,
          'reviewCredits': 2000,
          'webhooks': 25,
          'wafRules': 2,
          'environments': 3,
          'projects': 2,
          'platforms': 3,
          'users': 25,
          'teams': 25,
          'databases': 25,
          'databasesReads': 500000,
          'databasesWrites': 250000,
          'databasesBatchSize': 100,
          'buckets': 25,
          'fileSize': 25,
          'functions': 25,
          'sites': 1,
          'executions': 25,
          'executionsRetentionCount': 10000,
          'GBHours': 100,
          'realtime': 25,
          'realtimeMessages': 100000,
          'messages': 1000,
          'topics': 1,
          'authPhone': 10,
          'domains': 5,
          'analyticsProperties': 5,
          'usageLogs': 30,
          'projectInactivityDays': 7,
          'alertLimit': 80,
          'monitors': 25,
          'probes': 1,
          'monitorsAllowProbes': true,
          'alertInterval': 60,
          'probeInterval': 60,
          'escalations': 10,
          'escalationSteps': 10,
          'alertRetention': 90,
          'addons': <String, dynamic>{},
          'budgetCapEnabled': true,
          'customSmtp': true,
          'emailBranding': true,
          'requiresPaymentMethod': true,
          'requiresBillingAddress': true,
          'isAvailable': true,
          'selfService': true,
          'premiumSupport': true,
          'budgeting': true,
          'supportsMockNumbers': true,
          'supportsOrganizationRoles': true,
          'supportsCredits': true,
          'supportsDedicatedDatabases': true,
          'supportsAI': true,
          'supportsDisposableEmailValidation': true,
          'supportsCanonicalEmailValidation': true,
          'supportsFreeEmailValidation': true,
          'supportsCorporateEmailValidation': true,
          'supportsProjectSpecificRoles': true,
          'usagePerProject': true,
          'supportedAddons': <String, dynamic>{
            'baa': true,
            'premiumGeoDB': true,
            'premiumGeoDBOrg': true,
            'sso': true,
            'ssoOrg': true,
            'backup_recovery': true,
            'ldap': true,
          },
          'deploymentSize': 30,
          'buildSize': 2000,
          'functionsIntervalMinimum': 60,
          'functionsAllowCron': true,
          'databasesAllowEncrypt': true,
          'group': "pro",
          'databaseComputeCredit': 10,
        },
        'billingEmail': "billing@org.example",
        'status': "active",
        'markedForDeletion': true,
        'ssoRequired': true,
        'platform': "imagine",
        'projects': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.get();
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/organization",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
      expect(response, isA<models.Organization>());
    });

    test('test method update()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'name': "VIP",
        'total': 7,
        'prefs': <String, dynamic>{},
        'budgetAlerts': [],
        'budgetNotify': [],
        'budgetCritical': [],
        'reviewCreditsOverage': true,
        'billingPlan': "tier-1",
        'billingPlanId': "tier-1",
        'billingPlanDetails': <String, dynamic>{
          '\$id': "tier-0",
          'name': "Hobby",
          'desc': "Hobby plan",
          'order': 0,
          'price': 25,
          'trial': 14,
          'bandwidth': 25,
          'storage': 25,
          'imageTransformations': 100,
          'screenshotsGenerated': 50,
          'reviewCredits': 2000,
          'webhooks': 25,
          'wafRules': 2,
          'environments': 3,
          'projects': 2,
          'platforms': 3,
          'users': 25,
          'teams': 25,
          'databases': 25,
          'databasesReads': 500000,
          'databasesWrites': 250000,
          'databasesBatchSize': 100,
          'buckets': 25,
          'fileSize': 25,
          'functions': 25,
          'sites': 1,
          'executions': 25,
          'executionsRetentionCount': 10000,
          'GBHours': 100,
          'realtime': 25,
          'realtimeMessages': 100000,
          'messages': 1000,
          'topics': 1,
          'authPhone': 10,
          'domains': 5,
          'analyticsProperties': 5,
          'usageLogs': 30,
          'projectInactivityDays': 7,
          'alertLimit': 80,
          'monitors': 25,
          'probes': 1,
          'monitorsAllowProbes': true,
          'alertInterval': 60,
          'probeInterval': 60,
          'escalations': 10,
          'escalationSteps': 10,
          'alertRetention': 90,
          'addons': <String, dynamic>{},
          'budgetCapEnabled': true,
          'customSmtp': true,
          'emailBranding': true,
          'requiresPaymentMethod': true,
          'requiresBillingAddress': true,
          'isAvailable': true,
          'selfService': true,
          'premiumSupport': true,
          'budgeting': true,
          'supportsMockNumbers': true,
          'supportsOrganizationRoles': true,
          'supportsCredits': true,
          'supportsDedicatedDatabases': true,
          'supportsAI': true,
          'supportsDisposableEmailValidation': true,
          'supportsCanonicalEmailValidation': true,
          'supportsFreeEmailValidation': true,
          'supportsCorporateEmailValidation': true,
          'supportsProjectSpecificRoles': true,
          'usagePerProject': true,
          'supportedAddons': <String, dynamic>{
            'baa': true,
            'premiumGeoDB': true,
            'premiumGeoDBOrg': true,
            'sso': true,
            'ssoOrg': true,
            'backup_recovery': true,
            'ldap': true,
          },
          'deploymentSize': 30,
          'buildSize': 2000,
          'functionsIntervalMinimum': 60,
          'functionsAllowCron': true,
          'databasesAllowEncrypt': true,
          'group': "pro",
          'databaseComputeCredit': 10,
        },
        'billingEmail': "billing@org.example",
        'status': "active",
        'markedForDeletion': true,
        'ssoRequired': true,
        'platform': "imagine",
        'projects': [],
      };

      when(
        client.call(
          HttpMethod.put,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.update(
        name: "<NAME>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.put,
          path: "/organization",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "name": "<NAME>",
      });
      expect(response, isA<models.Organization>());
    });

    test('test method delete()', () async {
      final data = '';

      when(
        client.call(
          HttpMethod.delete,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.delete();
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.delete,
          path: "/organization",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
    });

    test('test method listEscalations()', () async {
      final Map<String, dynamic> data = {
        'total': 5,
        'escalations': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.listEscalations(
        queries: [],
        total: false,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/organization/escalations",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "queries": isA<List>(),
        "total": false,
      });
      expect(response, isA<models.EscalationList>());
    });

    test('test method createEscalation()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'name': "Platform",
        'steps': [],
        'repeat': 2,
      };

      when(
        client.call(
          HttpMethod.post,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.createEscalation(
        escalationId: "<ESCALATION_ID>",
        name: "<NAME>",
        steps: [],
        repeat: 1,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.post,
          path: "/organization/escalations",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "escalationId": "<ESCALATION_ID>",
        "name": "<NAME>",
        "steps": isA<List>(),
        "repeat": 1,
      });
      expect(response, isA<models.Escalation>());
    });

    test('test method getEscalation()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'name': "Platform",
        'steps': [],
        'repeat': 2,
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.getEscalation(
        escalationId: "<ESCALATION_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/organization/escalations/%3CESCALATION_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
      expect(response, isA<models.Escalation>());
    });

    test('test method updateEscalation()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'name': "Platform",
        'steps': [],
        'repeat': 2,
      };

      when(
        client.call(
          HttpMethod.patch,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.updateEscalation(
        escalationId: "<ESCALATION_ID>",
        name: "<NAME>",
        steps: [],
        repeat: 1,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.patch,
          path: "/organization/escalations/%3CESCALATION_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "name": "<NAME>",
        "steps": isA<List>(),
        "repeat": 1,
      });
      expect(response, isA<models.Escalation>());
    });

    test('test method deleteEscalation()', () async {
      final data = '';

      when(
        client.call(
          HttpMethod.delete,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.deleteEscalation(
        escalationId: "<ESCALATION_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.delete,
          path: "/organization/escalations/%3CESCALATION_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
    });

    test('test method listInstallations()', () async {
      final Map<String, dynamic> data = {
        'total': 5,
        'installations': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.listInstallations(
        queries: [],
        total: false,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/organization/installations",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "queries": isA<List>(),
        "total": false,
      });
      expect(response, isA<models.AppInstallationList>());
    });

    test('test method createInstallation()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'appId': "5e5ea5c16897e",
        'teamId': "5e5ea5c16897e",
        'scopes': [],
        'authorizationDetails': [],
        'createdById': "5e5ea5c16897e",
        'createdByName': "Walter White",
      };

      when(
        client.call(
          HttpMethod.post,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.createInstallation(
        appId: "<APP_ID>",
        authorizationDetails: "<AUTHORIZATION_DETAILS>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.post,
          path: "/organization/installations",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "appId": "<APP_ID>",
        "authorizationDetails": "<AUTHORIZATION_DETAILS>",
      });
      expect(response, isA<models.AppInstallation>());
    });

    test('test method getInstallation()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'appId': "5e5ea5c16897e",
        'teamId': "5e5ea5c16897e",
        'scopes': [],
        'authorizationDetails': [],
        'createdById': "5e5ea5c16897e",
        'createdByName': "Walter White",
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.getInstallation(
        installationId: "<INSTALLATION_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/organization/installations/%3CINSTALLATION_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
      expect(response, isA<models.AppInstallation>());
    });

    test('test method updateInstallation()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'appId': "5e5ea5c16897e",
        'teamId': "5e5ea5c16897e",
        'scopes': [],
        'authorizationDetails': [],
        'createdById': "5e5ea5c16897e",
        'createdByName': "Walter White",
      };

      when(
        client.call(
          HttpMethod.put,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.updateInstallation(
        installationId: "<INSTALLATION_ID>",
        authorizationDetails: "<AUTHORIZATION_DETAILS>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.put,
          path: "/organization/installations/%3CINSTALLATION_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "authorizationDetails": "<AUTHORIZATION_DETAILS>",
      });
      expect(response, isA<models.AppInstallation>());
    });

    test('test method deleteInstallation()', () async {
      final data = '';

      when(
        client.call(
          HttpMethod.delete,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.deleteInstallation(
        installationId: "<INSTALLATION_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.delete,
          path: "/organization/installations/%3CINSTALLATION_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
    });

    test('test method listMemberships()', () async {
      final Map<String, dynamic> data = {
        'total': 5,
        'memberships': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.listMemberships(
        queries: [],
        search: "<SEARCH>",
        total: false,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/organization/memberships",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "queries": isA<List>(),
        "search": "<SEARCH>",
        "total": false,
      });
      expect(response, isA<models.MembershipList>());
    });

    test('test method createMembership()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'userId': "5e5ea5c16897e",
        'userName': "John Doe",
        'userEmail': "john@appwrite.io",
        'userPhone': "+1 555 555 5555",
        'teamId': "5e5ea5c16897e",
        'teamName': "VIP",
        'invited': "2020-10-15T06:38:00.000+00:00",
        'joined': "2020-10-15T06:38:00.000+00:00",
        'confirm': true,
        'mfa': true,
        'userAccessedAt': "2020-10-15T06:38:00.000+00:00",
        'roles': [],
      };

      when(
        client.call(
          HttpMethod.post,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.createMembership(
        roles: [],
        email: "email@example.com",
        userId: "<USER_ID>",
        phone: "+12065550100",
        url: "https://example.com",
        name: "<NAME>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.post,
          path: "/organization/memberships",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "email": "email@example.com",
        "userId": "<USER_ID>",
        "phone": "+12065550100",
        "roles": isA<List>(),
        "url": "https://example.com",
        "name": "<NAME>",
      });
      expect(response, isA<models.Membership>());
    });

    test('test method getMembership()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'userId': "5e5ea5c16897e",
        'userName': "John Doe",
        'userEmail': "john@appwrite.io",
        'userPhone': "+1 555 555 5555",
        'teamId': "5e5ea5c16897e",
        'teamName': "VIP",
        'invited': "2020-10-15T06:38:00.000+00:00",
        'joined': "2020-10-15T06:38:00.000+00:00",
        'confirm': true,
        'mfa': true,
        'userAccessedAt': "2020-10-15T06:38:00.000+00:00",
        'roles': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.getMembership(
        membershipId: "<MEMBERSHIP_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/organization/memberships/%3CMEMBERSHIP_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
      expect(response, isA<models.Membership>());
    });

    test('test method updateMembership()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'userId': "5e5ea5c16897e",
        'userName': "John Doe",
        'userEmail': "john@appwrite.io",
        'userPhone': "+1 555 555 5555",
        'teamId': "5e5ea5c16897e",
        'teamName': "VIP",
        'invited': "2020-10-15T06:38:00.000+00:00",
        'joined': "2020-10-15T06:38:00.000+00:00",
        'confirm': true,
        'mfa': true,
        'userAccessedAt': "2020-10-15T06:38:00.000+00:00",
        'roles': [],
      };

      when(
        client.call(
          HttpMethod.patch,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.updateMembership(
        membershipId: "<MEMBERSHIP_ID>",
        roles: [],
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.patch,
          path: "/organization/memberships/%3CMEMBERSHIP_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "roles": isA<List>(),
      });
      expect(response, isA<models.Membership>());
    });

    test('test method deleteMembership()', () async {
      final data = '';

      when(
        client.call(
          HttpMethod.delete,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.deleteMembership(
        membershipId: "<MEMBERSHIP_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.delete,
          path: "/organization/memberships/%3CMEMBERSHIP_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
    });

    test('test method listProjects()', () async {
      final Map<String, dynamic> data = {
        'total': 5,
        'projects': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.listProjects(
        queries: [],
        search: "<SEARCH>",
        total: false,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/organization/projects",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "queries": isA<List>(),
        "search": "<SEARCH>",
        "total": false,
      });
      expect(response, isA<models.ProjectList>());
    });

    test('test method createProject()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'name': "New Project",
        'teamId': "1592981250",
        'region': "fra",
        'smtpEnabled': true,
        'smtpSenderName': "John Appwrite",
        'smtpSenderEmail': "john@appwrite.io",
        'smtpReplyToName': "Support Team",
        'smtpReplyToEmail': "support@appwrite.io",
        'smtpHost': "mail.appwrite.io",
        'smtpPort': 25,
        'smtpUsername': "emailuser",
        'smtpPassword': "smtp-password",
        'smtpSecure': "tls",
        'ldapEnabled': true,
        'ldapHosts': [],
        'ldapPort': 636,
        'ldapEncryption': "ldaps",
        'ldapVerification': true,
        'ldapCertificate': "",
        'ldapTimeout': 10,
        'ldapBaseDn': "ou=people,dc=example,dc=com",
        'ldapBindDn': "cn=appwrite,ou=services,dc=example,dc=com",
        'ldapBindPassword': "ldap-password",
        'ldapUserFilter': "(uid={username})",
        'ldapRequiredGroupDn': "cn=staff,ou=groups,dc=example,dc=com",
        'ldapIdAttribute': "entryUUID",
        'ldapEmailAttribute': "mail",
        'ldapNameAttribute': "cn",
        'ldapPhoneAttribute': "mobile",
        'pingCount': 1,
        'pingedAt': "2020-10-15T06:38:00.000+00:00",
        'labels': [],
        'status': "active",
        'onboarding': <String, dynamic>{},
        'authMethods': [],
        'services': [],
        'protocols': [],
        'blocks': [],
        'consoleAccessedAt': "2020-10-15T06:38:00.000+00:00",
      };

      when(
        client.call(
          HttpMethod.post,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.createProject(
        projectId: "<PROJECT_ID>",
        name: "<NAME>",
        region: enums.Region.fra,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.post,
          path: "/organization/projects",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "projectId": "<PROJECT_ID>",
        "name": "<NAME>",
        "region": enums.Region.fra.value,
      });
      expect(response, isA<models.Project>());
    });

    test('test method getProject()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'name': "New Project",
        'teamId': "1592981250",
        'region': "fra",
        'smtpEnabled': true,
        'smtpSenderName': "John Appwrite",
        'smtpSenderEmail': "john@appwrite.io",
        'smtpReplyToName': "Support Team",
        'smtpReplyToEmail': "support@appwrite.io",
        'smtpHost': "mail.appwrite.io",
        'smtpPort': 25,
        'smtpUsername': "emailuser",
        'smtpPassword': "smtp-password",
        'smtpSecure': "tls",
        'ldapEnabled': true,
        'ldapHosts': [],
        'ldapPort': 636,
        'ldapEncryption': "ldaps",
        'ldapVerification': true,
        'ldapCertificate': "",
        'ldapTimeout': 10,
        'ldapBaseDn': "ou=people,dc=example,dc=com",
        'ldapBindDn': "cn=appwrite,ou=services,dc=example,dc=com",
        'ldapBindPassword': "ldap-password",
        'ldapUserFilter': "(uid={username})",
        'ldapRequiredGroupDn': "cn=staff,ou=groups,dc=example,dc=com",
        'ldapIdAttribute': "entryUUID",
        'ldapEmailAttribute': "mail",
        'ldapNameAttribute': "cn",
        'ldapPhoneAttribute': "mobile",
        'pingCount': 1,
        'pingedAt': "2020-10-15T06:38:00.000+00:00",
        'labels': [],
        'status': "active",
        'onboarding': <String, dynamic>{},
        'authMethods': [],
        'services': [],
        'protocols': [],
        'blocks': [],
        'consoleAccessedAt': "2020-10-15T06:38:00.000+00:00",
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.getProject(
        projectId: "<PROJECT_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/organization/projects/%3CPROJECT_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
      expect(response, isA<models.Project>());
    });

    test('test method updateProject()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'name': "New Project",
        'teamId': "1592981250",
        'region': "fra",
        'smtpEnabled': true,
        'smtpSenderName': "John Appwrite",
        'smtpSenderEmail': "john@appwrite.io",
        'smtpReplyToName': "Support Team",
        'smtpReplyToEmail': "support@appwrite.io",
        'smtpHost': "mail.appwrite.io",
        'smtpPort': 25,
        'smtpUsername': "emailuser",
        'smtpPassword': "smtp-password",
        'smtpSecure': "tls",
        'ldapEnabled': true,
        'ldapHosts': [],
        'ldapPort': 636,
        'ldapEncryption': "ldaps",
        'ldapVerification': true,
        'ldapCertificate': "",
        'ldapTimeout': 10,
        'ldapBaseDn': "ou=people,dc=example,dc=com",
        'ldapBindDn': "cn=appwrite,ou=services,dc=example,dc=com",
        'ldapBindPassword': "ldap-password",
        'ldapUserFilter': "(uid={username})",
        'ldapRequiredGroupDn': "cn=staff,ou=groups,dc=example,dc=com",
        'ldapIdAttribute': "entryUUID",
        'ldapEmailAttribute': "mail",
        'ldapNameAttribute': "cn",
        'ldapPhoneAttribute': "mobile",
        'pingCount': 1,
        'pingedAt': "2020-10-15T06:38:00.000+00:00",
        'labels': [],
        'status': "active",
        'onboarding': <String, dynamic>{},
        'authMethods': [],
        'services': [],
        'protocols': [],
        'blocks': [],
        'consoleAccessedAt': "2020-10-15T06:38:00.000+00:00",
      };

      when(
        client.call(
          HttpMethod.patch,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.updateProject(
        projectId: "<PROJECT_ID>",
        name: "<NAME>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.patch,
          path: "/organization/projects/%3CPROJECT_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "name": "<NAME>",
      });
      expect(response, isA<models.Project>());
    });

    test('test method deleteProject()', () async {
      final data = '';

      when(
        client.call(
          HttpMethod.delete,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.deleteProject(
        projectId: "<PROJECT_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.delete,
          path: "/organization/projects/%3CPROJECT_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
    });

    test('test method listProjectKeys()', () async {
      final Map<String, dynamic> data = {
        'total': 5,
        'keys': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.listProjectKeys(
        projectId: "<PROJECT_ID>",
        queries: [],
        total: false,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/organization/projects/%3CPROJECT_ID%3E/keys",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "queries": isA<List>(),
        "total": false,
      });
      expect(response, isA<models.KeyList>());
    });

    test('test method createEphemeralProjectKey()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'name': "My API Key",
        'description': "Used by the nightly backup job.",
        'expire': "2020-10-15T06:38:00.000+00:00",
        'scopes': [],
        'secret': "919c2d18fb5d4...a2ae413da83346ad2",
        'accessedAt': "2020-10-15T06:38:00.000+00:00",
        'sdks': [],
      };

      when(
        client.call(
          HttpMethod.post,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.createEphemeralProjectKey(
        projectId: "<PROJECT_ID>",
        scopes: [enums.ProjectKeyScopes.usersRead],
        duration: 1,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.post,
          path: "/organization/projects/%3CPROJECT_ID%3E/keys/ephemeral",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "scopes": isA<List>(),
        "duration": 1,
      });
      expect(response, isA<models.EphemeralKey>());
    });

    test('test method getProjectKey()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'name': "My API Key",
        'description': "Used by the nightly backup job.",
        'expire': "2020-10-15T06:38:00.000+00:00",
        'scopes': [],
        'secret': "919c2d18fb5d4...a2ae413da83346ad2",
        'accessedAt': "2020-10-15T06:38:00.000+00:00",
        'sdks': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.getProjectKey(
        projectId: "<PROJECT_ID>",
        keyId: "<KEY_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/organization/projects/%3CPROJECT_ID%3E/keys/%3CKEY_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
      expect(response, isA<models.Key>());
    });

    test('test method updateProjectKey()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'name': "My API Key",
        'description': "Used by the nightly backup job.",
        'expire': "2020-10-15T06:38:00.000+00:00",
        'scopes': [],
        'secret': "919c2d18fb5d4...a2ae413da83346ad2",
        'accessedAt': "2020-10-15T06:38:00.000+00:00",
        'sdks': [],
      };

      when(
        client.call(
          HttpMethod.put,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.updateProjectKey(
        projectId: "<PROJECT_ID>",
        keyId: "<KEY_ID>",
        name: "<NAME>",
        scopes: [enums.ProjectKeyScopes.usersRead],
        expire: "2020-10-15T06:38:00.000+00:00",
        description: "<DESCRIPTION>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.put,
          path: "/organization/projects/%3CPROJECT_ID%3E/keys/%3CKEY_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "name": "<NAME>",
        "scopes": isA<List>(),
        "expire": "2020-10-15T06:38:00.000+00:00",
        "description": "<DESCRIPTION>",
      });
      expect(response, isA<models.Key>());
    });

    test('test method deleteProjectKey()', () async {
      final data = '';

      when(
        client.call(
          HttpMethod.delete,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await organization.deleteProjectKey(
        projectId: "<PROJECT_ID>",
        keyId: "<KEY_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.delete,
          path: "/organization/projects/%3CPROJECT_ID%3E/keys/%3CKEY_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
    });
  });
}
