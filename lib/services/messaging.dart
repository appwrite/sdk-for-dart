part of '../dart_appwrite.dart';

/// The Messaging service allows you to send messages to any provider type
/// (SMTP, push notification, SMS, etc.).
class Messaging extends Service {
  Messaging(super.client);

  /// Get a list of all messages from the current Appwrite project.
  Future<models.MessageList> listMessages({
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    final String apiPath = '/messaging/messages';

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

    return models.MessageList.fromMap(res.data);
  }

  /// Create a new email message.
  Future<models.Message> createEmail({
    required String messageId,
    required String subject,
    required String content,
    List<String>? topics,
    List<String>? users,
    List<String>? targets,
    List<String>? cc,
    List<String>? bcc,
    List<String>? attachments,
    bool? draft,
    bool? html,
    String? scheduledAt,
    String? replyToEmail,
    String? replyToName,
    List<String>? emails,
  }) async {
    final String apiPath = '/messaging/messages/email';

    final Map<String, dynamic> apiParams = {
      'messageId': messageId,
      'subject': subject,
      'content': content,
      if (topics != null) 'topics': topics,
      if (users != null) 'users': users,
      if (targets != null) 'targets': targets,
      if (cc != null) 'cc': cc,
      if (bcc != null) 'bcc': bcc,
      if (attachments != null) 'attachments': attachments,
      if (draft != null) 'draft': draft,
      if (html != null) 'html': html,
      if (scheduledAt != null) 'scheduledAt': scheduledAt,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (emails != null) 'emails': emails,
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

    return models.Message.fromMap(res.data);
  }

  /// Update an email message by its unique ID. This endpoint only works on
  /// messages that are in draft status. Messages that are already processing,
  /// sent, or failed cannot be updated.
  Future<models.Message> updateEmail({
    required String messageId,
    List<String>? topics,
    List<String>? users,
    List<String>? targets,
    String? subject,
    String? content,
    bool? draft,
    bool? html,
    List<String>? cc,
    List<String>? bcc,
    String? scheduledAt,
    List<String>? attachments,
    String? replyToEmail,
    String? replyToName,
    List<String>? emails,
  }) async {
    if (messageId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "messageId"',
      );
    }

    final String apiPath = '/messaging/messages/email/{messageId}'.replaceAll(
      '{messageId}',
      _encodePath(messageId),
    );

    final Map<String, dynamic> apiParams = {
      if (topics != null) 'topics': topics,
      if (users != null) 'users': users,
      if (targets != null) 'targets': targets,
      if (subject != null) 'subject': subject,
      if (content != null) 'content': content,
      if (draft != null) 'draft': draft,
      if (html != null) 'html': html,
      if (cc != null) 'cc': cc,
      if (bcc != null) 'bcc': bcc,
      if (scheduledAt != null) 'scheduledAt': scheduledAt,
      if (attachments != null) 'attachments': attachments,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (emails != null) 'emails': emails,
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

    return models.Message.fromMap(res.data);
  }

  /// Create a new push notification.
  Future<models.Message> createPush({
    required String messageId,
    String? title,
    String? body,
    List<String>? topics,
    List<String>? users,
    List<String>? targets,
    Map? data,
    String? action,
    String? image,
    String? icon,
    String? sound,
    String? color,
    String? tag,
    int? badge,
    bool? draft,
    String? scheduledAt,
    bool? contentAvailable,
    bool? critical,
    enums.MessagePriority? priority,
    String? channelId,
    bool? mutableContent,
  }) async {
    final String apiPath = '/messaging/messages/push';

    final Map<String, dynamic> apiParams = {
      'messageId': messageId,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (topics != null) 'topics': topics,
      if (users != null) 'users': users,
      if (targets != null) 'targets': targets,
      if (data != null) 'data': data,
      if (action != null) 'action': action,
      if (image != null) 'image': image,
      if (icon != null) 'icon': icon,
      if (sound != null) 'sound': sound,
      if (color != null) 'color': color,
      if (tag != null) 'tag': tag,
      if (badge != null) 'badge': badge,
      if (draft != null) 'draft': draft,
      if (scheduledAt != null) 'scheduledAt': scheduledAt,
      if (contentAvailable != null) 'contentAvailable': contentAvailable,
      if (critical != null) 'critical': critical,
      if (priority != null) 'priority': priority?.value,
      if (channelId != null) 'channelId': channelId,
      if (mutableContent != null) 'mutableContent': mutableContent,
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

    return models.Message.fromMap(res.data);
  }

  /// Update a push notification by its unique ID. This endpoint only works on
  /// messages that are in draft status. Messages that are already processing,
  /// sent, or failed cannot be updated.
  Future<models.Message> updatePush({
    required String messageId,
    List<String>? topics,
    List<String>? users,
    List<String>? targets,
    String? title,
    String? body,
    Map? data,
    String? action,
    String? image,
    String? icon,
    String? sound,
    String? color,
    String? tag,
    int? badge,
    bool? draft,
    String? scheduledAt,
    bool? contentAvailable,
    bool? critical,
    enums.MessagePriority? priority,
    String? channelId,
    bool? mutableContent,
  }) async {
    if (messageId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "messageId"',
      );
    }

    final String apiPath = '/messaging/messages/push/{messageId}'.replaceAll(
      '{messageId}',
      _encodePath(messageId),
    );

    final Map<String, dynamic> apiParams = {
      if (topics != null) 'topics': topics,
      if (users != null) 'users': users,
      if (targets != null) 'targets': targets,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (data != null) 'data': data,
      if (action != null) 'action': action,
      if (image != null) 'image': image,
      if (icon != null) 'icon': icon,
      if (sound != null) 'sound': sound,
      if (color != null) 'color': color,
      if (tag != null) 'tag': tag,
      if (badge != null) 'badge': badge,
      if (draft != null) 'draft': draft,
      if (scheduledAt != null) 'scheduledAt': scheduledAt,
      if (contentAvailable != null) 'contentAvailable': contentAvailable,
      if (critical != null) 'critical': critical,
      if (priority != null) 'priority': priority?.value,
      if (channelId != null) 'channelId': channelId,
      if (mutableContent != null) 'mutableContent': mutableContent,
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

    return models.Message.fromMap(res.data);
  }

  /// Create a new SMS message.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Messaging.createSMS` instead.',
  )
  Future<models.Message> createSms({
    required String messageId,
    required String content,
    List<String>? topics,
    List<String>? users,
    List<String>? targets,
    bool? draft,
    String? scheduledAt,
  }) async {
    final String apiPath = '/messaging/messages/sms';

    final Map<String, dynamic> apiParams = {
      'messageId': messageId,
      'content': content,
      if (topics != null) 'topics': topics,
      if (users != null) 'users': users,
      if (targets != null) 'targets': targets,
      if (draft != null) 'draft': draft,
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

    return models.Message.fromMap(res.data);
  }

  /// Create a new SMS message.
  Future<models.Message> createSMS({
    required String messageId,
    required String content,
    List<String>? topics,
    List<String>? users,
    List<String>? targets,
    bool? draft,
    String? scheduledAt,
  }) async {
    final String apiPath = '/messaging/messages/sms';

    final Map<String, dynamic> apiParams = {
      'messageId': messageId,
      'content': content,
      if (topics != null) 'topics': topics,
      if (users != null) 'users': users,
      if (targets != null) 'targets': targets,
      if (draft != null) 'draft': draft,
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

    return models.Message.fromMap(res.data);
  }

  /// Update an SMS message by its unique ID. This endpoint only works on
  /// messages that are in draft status. Messages that are already processing,
  /// sent, or failed cannot be updated.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Messaging.updateSMS` instead.',
  )
  Future<models.Message> updateSms({
    required String messageId,
    List<String>? topics,
    List<String>? users,
    List<String>? targets,
    String? content,
    bool? draft,
    String? scheduledAt,
  }) async {
    if (messageId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "messageId"',
      );
    }

    final String apiPath = '/messaging/messages/sms/{messageId}'.replaceAll(
      '{messageId}',
      _encodePath(messageId),
    );

    final Map<String, dynamic> apiParams = {
      if (topics != null) 'topics': topics,
      if (users != null) 'users': users,
      if (targets != null) 'targets': targets,
      if (content != null) 'content': content,
      if (draft != null) 'draft': draft,
      if (scheduledAt != null) 'scheduledAt': scheduledAt,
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

    return models.Message.fromMap(res.data);
  }

  /// Update an SMS message by its unique ID. This endpoint only works on
  /// messages that are in draft status. Messages that are already processing,
  /// sent, or failed cannot be updated.
  Future<models.Message> updateSMS({
    required String messageId,
    List<String>? topics,
    List<String>? users,
    List<String>? targets,
    String? content,
    bool? draft,
    String? scheduledAt,
  }) async {
    if (messageId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "messageId"',
      );
    }

    final String apiPath = '/messaging/messages/sms/{messageId}'.replaceAll(
      '{messageId}',
      _encodePath(messageId),
    );

    final Map<String, dynamic> apiParams = {
      if (topics != null) 'topics': topics,
      if (users != null) 'users': users,
      if (targets != null) 'targets': targets,
      if (content != null) 'content': content,
      if (draft != null) 'draft': draft,
      if (scheduledAt != null) 'scheduledAt': scheduledAt,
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

    return models.Message.fromMap(res.data);
  }

  /// Get a message by its unique ID.
  Future<models.Message> getMessage({
    required String messageId,
  }) async {
    if (messageId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "messageId"',
      );
    }

    final String apiPath = '/messaging/messages/{messageId}'.replaceAll(
      '{messageId}',
      _encodePath(messageId),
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

    return models.Message.fromMap(res.data);
  }

  /// Delete a message. If the message is not a draft or scheduled, but has been
  /// sent, this will not recall the message.
  Future delete({
    required String messageId,
  }) async {
    if (messageId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "messageId"',
      );
    }

    final String apiPath = '/messaging/messages/{messageId}'.replaceAll(
      '{messageId}',
      _encodePath(messageId),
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

  /// Get a list of the targets associated with a message.
  Future<models.TargetList> listTargets({
    required String messageId,
    List<String>? queries,
    bool? total,
  }) async {
    if (messageId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "messageId"',
      );
    }

    final String apiPath = '/messaging/messages/{messageId}/targets'.replaceAll(
      '{messageId}',
      _encodePath(messageId),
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

    return models.TargetList.fromMap(res.data);
  }

  /// Get a list of all providers from the current Appwrite project.
  Future<models.ProviderList> listProviders({
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    final String apiPath = '/messaging/providers';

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

    return models.ProviderList.fromMap(res.data);
  }

  /// Create a new Apple Push Notification service provider.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Messaging.createAPNSProvider` instead.',
  )
  Future<models.Provider> createApnsProvider({
    required String providerId,
    required String name,
    String? authKey,
    String? authKeyId,
    String? teamId,
    String? bundleId,
    bool? sandbox,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/apns';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (authKey != null) 'authKey': authKey,
      if (authKeyId != null) 'authKeyId': authKeyId,
      if (teamId != null) 'teamId': teamId,
      if (bundleId != null) 'bundleId': bundleId,
      if (sandbox != null) 'sandbox': sandbox,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Apple Push Notification service provider.
  Future<models.Provider> createAPNSProvider({
    required String providerId,
    required String name,
    String? authKey,
    String? authKeyId,
    String? teamId,
    String? bundleId,
    bool? sandbox,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/apns';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (authKey != null) 'authKey': authKey,
      if (authKeyId != null) 'authKeyId': authKeyId,
      if (teamId != null) 'teamId': teamId,
      if (bundleId != null) 'bundleId': bundleId,
      if (sandbox != null) 'sandbox': sandbox,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Apple Push Notification service provider by its unique ID.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Messaging.updateAPNSProvider` instead.',
  )
  Future<models.Provider> updateApnsProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? authKey,
    String? authKeyId,
    String? teamId,
    String? bundleId,
    bool? sandbox,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/messaging/providers/apns/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (authKey != null) 'authKey': authKey,
      if (authKeyId != null) 'authKeyId': authKeyId,
      if (teamId != null) 'teamId': teamId,
      if (bundleId != null) 'bundleId': bundleId,
      if (sandbox != null) 'sandbox': sandbox,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Apple Push Notification service provider by its unique ID.
  Future<models.Provider> updateAPNSProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? authKey,
    String? authKeyId,
    String? teamId,
    String? bundleId,
    bool? sandbox,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/messaging/providers/apns/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (authKey != null) 'authKey': authKey,
      if (authKeyId != null) 'authKeyId': authKeyId,
      if (teamId != null) 'teamId': teamId,
      if (bundleId != null) 'bundleId': bundleId,
      if (sandbox != null) 'sandbox': sandbox,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Appwrite push provider.
  Future<models.Provider> createAppwriteProvider({
    required String providerId,
    required String name,
    bool? enabled,
    int? qos,
    int? expiry,
  }) async {
    final String apiPath = '/messaging/providers/appwrite';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (enabled != null) 'enabled': enabled,
      if (qos != null) 'qos': qos,
      if (expiry != null) 'expiry': expiry,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update an Appwrite push provider by its unique ID.
  Future<models.Provider> updateAppwriteProvider({
    required String providerId,
    String? name,
    bool? enabled,
    int? qos,
    int? expiry,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath =
        '/messaging/providers/appwrite/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (qos != null) 'qos': qos,
      if (expiry != null) 'expiry': expiry,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Bird email provider. It sends email through Bird's email API
  /// with a workspace API key that holds the `emails:write` scope.
  Future<models.Provider> createBirdEmailProvider({
    required String providerId,
    required String name,
    String? apiKey,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/bird-email';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (apiKey != null) 'apiKey': apiKey,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Bird email provider by its unique ID.
  Future<models.Provider> updateBirdEmailProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? apiKey,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath =
        '/messaging/providers/bird-email/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (apiKey != null) 'apiKey': apiKey,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Bird SMS provider. It sends SMS through Bird with a workspace
  /// API key that holds the `sms:write` scope.
  Future<models.Provider> createBirdSMSProvider({
    required String providerId,
    required String name,
    String? from,
    String? apiKey,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/bird-sms';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (from != null) 'from': from,
      if (apiKey != null) 'apiKey': apiKey,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Bird SMS provider by its unique ID.
  Future<models.Provider> updateBirdSMSProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? apiKey,
    String? from,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath =
        '/messaging/providers/bird-sms/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (apiKey != null) 'apiKey': apiKey,
      if (from != null) 'from': from,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Firebase Cloud Messaging provider.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Messaging.createFCMProvider` instead.',
  )
  Future<models.Provider> createFcmProvider({
    required String providerId,
    required String name,
    Map? serviceAccountJSON,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/fcm';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (serviceAccountJSON != null) 'serviceAccountJSON': serviceAccountJSON,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Firebase Cloud Messaging provider.
  Future<models.Provider> createFCMProvider({
    required String providerId,
    required String name,
    Map? serviceAccountJSON,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/fcm';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (serviceAccountJSON != null) 'serviceAccountJSON': serviceAccountJSON,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Firebase Cloud Messaging provider by its unique ID.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Messaging.updateFCMProvider` instead.',
  )
  Future<models.Provider> updateFcmProvider({
    required String providerId,
    String? name,
    bool? enabled,
    Map? serviceAccountJSON,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/messaging/providers/fcm/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (serviceAccountJSON != null) 'serviceAccountJSON': serviceAccountJSON,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Firebase Cloud Messaging provider by its unique ID.
  Future<models.Provider> updateFCMProvider({
    required String providerId,
    String? name,
    bool? enabled,
    Map? serviceAccountJSON,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/messaging/providers/fcm/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (serviceAccountJSON != null) 'serviceAccountJSON': serviceAccountJSON,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Mailgun provider.
  Future<models.Provider> createMailgunProvider({
    required String providerId,
    required String name,
    String? apiKey,
    String? domain,
    bool? isEuRegion,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/mailgun';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (apiKey != null) 'apiKey': apiKey,
      if (domain != null) 'domain': domain,
      if (isEuRegion != null) 'isEuRegion': isEuRegion,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Mailgun provider by its unique ID.
  Future<models.Provider> updateMailgunProvider({
    required String providerId,
    String? name,
    String? apiKey,
    String? domain,
    bool? isEuRegion,
    bool? enabled,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath =
        '/messaging/providers/mailgun/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (apiKey != null) 'apiKey': apiKey,
      if (domain != null) 'domain': domain,
      if (isEuRegion != null) 'isEuRegion': isEuRegion,
      if (enabled != null) 'enabled': enabled,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new MSG91 provider.
  Future<models.Provider> createMsg91Provider({
    required String providerId,
    required String name,
    String? templateId,
    String? senderId,
    String? authKey,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/msg91';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (templateId != null) 'templateId': templateId,
      if (senderId != null) 'senderId': senderId,
      if (authKey != null) 'authKey': authKey,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a MSG91 provider by its unique ID.
  Future<models.Provider> updateMsg91Provider({
    required String providerId,
    String? name,
    bool? enabled,
    String? templateId,
    String? senderId,
    String? authKey,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/messaging/providers/msg91/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (templateId != null) 'templateId': templateId,
      if (senderId != null) 'senderId': senderId,
      if (authKey != null) 'authKey': authKey,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Resend provider.
  Future<models.Provider> createResendProvider({
    required String providerId,
    required String name,
    String? apiKey,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/resend';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (apiKey != null) 'apiKey': apiKey,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Resend provider by its unique ID.
  Future<models.Provider> updateResendProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? apiKey,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath =
        '/messaging/providers/resend/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (apiKey != null) 'apiKey': apiKey,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Sendgrid provider.
  Future<models.Provider> createSendgridProvider({
    required String providerId,
    required String name,
    String? apiKey,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/sendgrid';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (apiKey != null) 'apiKey': apiKey,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Sendgrid provider by its unique ID.
  Future<models.Provider> updateSendgridProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? apiKey,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath =
        '/messaging/providers/sendgrid/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (apiKey != null) 'apiKey': apiKey,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Amazon SES provider.
  Future<models.Provider> createSesProvider({
    required String providerId,
    required String name,
    String? accessKey,
    String? secretKey,
    String? region,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/ses';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (accessKey != null) 'accessKey': accessKey,
      if (secretKey != null) 'secretKey': secretKey,
      if (region != null) 'region': region,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update an Amazon SES provider by its unique ID.
  Future<models.Provider> updateSesProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? accessKey,
    String? secretKey,
    String? region,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/messaging/providers/ses/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (accessKey != null) 'accessKey': accessKey,
      if (secretKey != null) 'secretKey': secretKey,
      if (region != null) 'region': region,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new SMTP provider.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Messaging.createSMTPProvider` instead.',
  )
  Future<models.Provider> createSmtpProvider({
    required String providerId,
    required String name,
    required String host,
    int? port,
    String? username,
    String? password,
    enums.SmtpEncryption? encryption,
    bool? autoTLS,
    String? mailer,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/smtp';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      'host': host,
      if (port != null) 'port': port,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (encryption != null) 'encryption': encryption?.value,
      if (autoTLS != null) 'autoTLS': autoTLS,
      if (mailer != null) 'mailer': mailer,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new SMTP provider.
  Future<models.Provider> createSMTPProvider({
    required String providerId,
    required String name,
    required String host,
    int? port,
    String? username,
    String? password,
    enums.SmtpEncryption? encryption,
    bool? autoTLS,
    String? mailer,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/smtp';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      'host': host,
      if (port != null) 'port': port,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (encryption != null) 'encryption': encryption?.value,
      if (autoTLS != null) 'autoTLS': autoTLS,
      if (mailer != null) 'mailer': mailer,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a SMTP provider by its unique ID.
  @Deprecated(
    'This API has been deprecated since 1.8.0. Please use `Messaging.updateSMTPProvider` instead.',
  )
  Future<models.Provider> updateSmtpProvider({
    required String providerId,
    String? name,
    String? host,
    int? port,
    String? username,
    String? password,
    enums.SmtpEncryption? encryption,
    bool? autoTLS,
    String? mailer,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
    bool? enabled,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/messaging/providers/smtp/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (host != null) 'host': host,
      if (port != null) 'port': port,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (encryption != null) 'encryption': encryption?.value,
      if (autoTLS != null) 'autoTLS': autoTLS,
      if (mailer != null) 'mailer': mailer,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a SMTP provider by its unique ID.
  Future<models.Provider> updateSMTPProvider({
    required String providerId,
    String? name,
    String? host,
    int? port,
    String? username,
    String? password,
    enums.SmtpEncryption? encryption,
    bool? autoTLS,
    String? mailer,
    String? fromName,
    String? fromEmail,
    String? replyToName,
    String? replyToEmail,
    bool? enabled,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/messaging/providers/smtp/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (host != null) 'host': host,
      if (port != null) 'port': port,
      if (username != null) 'username': username,
      if (password != null) 'password': password,
      if (encryption != null) 'encryption': encryption?.value,
      if (autoTLS != null) 'autoTLS': autoTLS,
      if (mailer != null) 'mailer': mailer,
      if (fromName != null) 'fromName': fromName,
      if (fromEmail != null) 'fromEmail': fromEmail,
      if (replyToName != null) 'replyToName': replyToName,
      if (replyToEmail != null) 'replyToEmail': replyToEmail,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Telesign provider.
  Future<models.Provider> createTelesignProvider({
    required String providerId,
    required String name,
    String? from,
    String? customerId,
    String? apiKey,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/telesign';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (from != null) 'from': from,
      if (customerId != null) 'customerId': customerId,
      if (apiKey != null) 'apiKey': apiKey,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Telesign provider by its unique ID.
  Future<models.Provider> updateTelesignProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? customerId,
    String? apiKey,
    String? from,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath =
        '/messaging/providers/telesign/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (customerId != null) 'customerId': customerId,
      if (apiKey != null) 'apiKey': apiKey,
      if (from != null) 'from': from,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Telnyx provider.
  Future<models.Provider> createTelnyxProvider({
    required String providerId,
    required String name,
    String? from,
    String? apiKey,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/telnyx';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (from != null) 'from': from,
      if (apiKey != null) 'apiKey': apiKey,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update the Telnyx provider.
  Future<models.Provider> updateTelnyxProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? apiKey,
    String? from,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath =
        '/messaging/providers/telnyx/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (apiKey != null) 'apiKey': apiKey,
      if (from != null) 'from': from,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Textmagic provider.
  Future<models.Provider> createTextmagicProvider({
    required String providerId,
    required String name,
    String? from,
    String? username,
    String? apiKey,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/textmagic';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (from != null) 'from': from,
      if (username != null) 'username': username,
      if (apiKey != null) 'apiKey': apiKey,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Textmagic provider by its unique ID.
  Future<models.Provider> updateTextmagicProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? username,
    String? apiKey,
    String? from,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath =
        '/messaging/providers/textmagic/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (username != null) 'username': username,
      if (apiKey != null) 'apiKey': apiKey,
      if (from != null) 'from': from,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Twilio provider.
  Future<models.Provider> createTwilioProvider({
    required String providerId,
    required String name,
    String? from,
    String? accountSid,
    String? authToken,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/twilio';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (from != null) 'from': from,
      if (accountSid != null) 'accountSid': accountSid,
      if (authToken != null) 'authToken': authToken,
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

    return models.Provider.fromMap(res.data);
  }

  /// Update a Twilio provider by its unique ID.
  Future<models.Provider> updateTwilioProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? accountSid,
    String? authToken,
    String? from,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath =
        '/messaging/providers/twilio/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (accountSid != null) 'accountSid': accountSid,
      if (authToken != null) 'authToken': authToken,
      if (from != null) 'from': from,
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

    return models.Provider.fromMap(res.data);
  }

  /// Create a new Vonage provider.
  Future<models.Provider> createVonageProvider({
    required String providerId,
    required String name,
    String? from,
    String? apiKey,
    String? apiSecret,
    bool? enabled,
  }) async {
    final String apiPath = '/messaging/providers/vonage';

    final Map<String, dynamic> apiParams = {
      'providerId': providerId,
      'name': name,
      if (from != null) 'from': from,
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
      HttpMethod.post,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
    );

    return models.Provider.fromMap(res.data);
  }

  /// Update a Vonage provider by its unique ID.
  Future<models.Provider> updateVonageProvider({
    required String providerId,
    String? name,
    bool? enabled,
    String? apiKey,
    String? apiSecret,
    String? from,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath =
        '/messaging/providers/vonage/{providerId}'.replaceAll(
      '{providerId}',
      _encodePath(providerId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (enabled != null) 'enabled': enabled,
      if (apiKey != null) 'apiKey': apiKey,
      if (apiSecret != null) 'apiSecret': apiSecret,
      if (from != null) 'from': from,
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

    return models.Provider.fromMap(res.data);
  }

  /// Get a provider by its unique ID.
  Future<models.Provider> getProvider({
    required String providerId,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/messaging/providers/{providerId}'.replaceAll(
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

    return models.Provider.fromMap(res.data);
  }

  /// Delete a provider by its unique ID.
  Future deleteProvider({
    required String providerId,
  }) async {
    if (providerId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "providerId"',
      );
    }

    final String apiPath = '/messaging/providers/{providerId}'.replaceAll(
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

  /// Get a list of all topics from the current Appwrite project.
  Future<models.TopicList> listTopics({
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    final String apiPath = '/messaging/topics';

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

    return models.TopicList.fromMap(res.data);
  }

  /// Create a new topic.
  Future<models.Topic> createTopic({
    required String topicId,
    required String name,
    List<String>? subscribe,
    int? qos,
    int? expiry,
    String? description,
  }) async {
    final String apiPath = '/messaging/topics';

    final Map<String, dynamic> apiParams = {
      'topicId': topicId,
      'name': name,
      if (subscribe != null) 'subscribe': subscribe,
      if (qos != null) 'qos': qos,
      if (expiry != null) 'expiry': expiry,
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

    return models.Topic.fromMap(res.data);
  }

  /// Get a topic by its unique ID.
  Future<models.Topic> getTopic({
    required String topicId,
  }) async {
    if (topicId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "topicId"',
      );
    }

    final String apiPath = '/messaging/topics/{topicId}'.replaceAll(
      '{topicId}',
      _encodePath(topicId),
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

    return models.Topic.fromMap(res.data);
  }

  /// Update a topic by its unique ID.
  Future<models.Topic> updateTopic({
    required String topicId,
    String? name,
    List<String>? subscribe,
    int? qos,
    int? expiry,
    String? description,
  }) async {
    if (topicId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "topicId"',
      );
    }

    final String apiPath = '/messaging/topics/{topicId}'.replaceAll(
      '{topicId}',
      _encodePath(topicId),
    );

    final Map<String, dynamic> apiParams = {
      if (name != null) 'name': name,
      if (subscribe != null) 'subscribe': subscribe,
      if (qos != null) 'qos': qos,
      if (expiry != null) 'expiry': expiry,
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

    return models.Topic.fromMap(res.data);
  }

  /// Delete a topic by its unique ID.
  Future deleteTopic({
    required String topicId,
  }) async {
    if (topicId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "topicId"',
      );
    }

    final String apiPath = '/messaging/topics/{topicId}'.replaceAll(
      '{topicId}',
      _encodePath(topicId),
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

  /// Get a list of all subscribers from the current Appwrite project.
  Future<models.SubscriberList> listSubscribers({
    required String topicId,
    List<String>? queries,
    String? search,
    bool? total,
  }) async {
    if (topicId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "topicId"',
      );
    }

    final String apiPath = '/messaging/topics/{topicId}/subscribers'.replaceAll(
      '{topicId}',
      _encodePath(topicId),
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

    return models.SubscriberList.fromMap(res.data);
  }

  /// Create a new subscriber.
  Future<models.Subscriber> createSubscriber({
    required String topicId,
    required String subscriberId,
    required String targetId,
  }) async {
    if (topicId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "topicId"',
      );
    }

    final String apiPath = '/messaging/topics/{topicId}/subscribers'.replaceAll(
      '{topicId}',
      _encodePath(topicId),
    );

    final Map<String, dynamic> apiParams = {
      'subscriberId': subscriberId,
      'targetId': targetId,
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

    return models.Subscriber.fromMap(res.data);
  }

  /// Get a subscriber by its unique ID.
  Future<models.Subscriber> getSubscriber({
    required String topicId,
    required String subscriberId,
  }) async {
    if (topicId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "topicId"',
      );
    }

    if (subscriberId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "subscriberId"',
      );
    }

    final String apiPath =
        '/messaging/topics/{topicId}/subscribers/{subscriberId}'
            .replaceAll(
              '{topicId}',
              _encodePath(topicId),
            )
            .replaceAll(
              '{subscriberId}',
              _encodePath(subscriberId),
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

    return models.Subscriber.fromMap(res.data);
  }

  /// Delete a subscriber by its unique ID.
  Future deleteSubscriber({
    required String topicId,
    required String subscriberId,
  }) async {
    if (topicId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "topicId"',
      );
    }

    if (subscriberId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "subscriberId"',
      );
    }

    final String apiPath =
        '/messaging/topics/{topicId}/subscribers/{subscriberId}'
            .replaceAll(
              '{topicId}',
              _encodePath(topicId),
            )
            .replaceAll(
              '{subscriberId}',
              _encodePath(subscriberId),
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
