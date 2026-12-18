part of '../../models.dart';

/// QR Token
class QrToken implements Model {
  /// QR token ID.
  final String $id;

  /// QR token creation date in ISO 8601 format.
  final String $createdAt;

  /// QR token secret. Only included when the token is created. Keep it on the device that is signing in: it reads the token status and, once the token is approved, it is exchanged for a session with the create session endpoint.
  final String secret;

  /// URL to show as a QR code. It is the URL the token was created with, with the token ID added as the `tokenId` query parameter.
  final String url;

  /// Security phrase of the token. Empty if a security phrase was not requested when creating the token. Show it on both devices so the user can confirm they match before approving.
  final String phrase;

  /// QR token status. Possible values are: `pending`, `approved`, `rejected`, or `expired`.
  final String status;

  /// QR token expiration date in ISO 8601 format.
  final String expire;

  /// IP in use when the token was created: the IP of the device that is signing in.
  final String ip;

  /// Operating system code name. View list of [available options](https://github.com/appwrite/appwrite/blob/master/docs/lists/os.json).
  final String osCode;

  /// Operating system name.
  final String osName;

  /// Operating system version.
  final String osVersion;

  /// Client type.
  final String clientType;

  /// Client code name. View list of [available options](https://github.com/appwrite/appwrite/blob/master/docs/lists/clients.json).
  final String clientCode;

  /// Client name.
  final String clientName;

  /// Client version.
  final String clientVersion;

  /// Client engine name.
  final String clientEngine;

  /// Client engine version.
  final String clientEngineVersion;

  /// Device name.
  final String deviceName;

  /// Device brand name.
  final String deviceBrand;

  /// Device model name.
  final String deviceModel;

  /// Country two-character ISO 3166-1 alpha code.
  final String countryCode;

  /// Country name.
  final String countryName;

  QrToken({
    required this.$id,
    required this.$createdAt,
    required this.secret,
    required this.url,
    required this.phrase,
    required this.status,
    required this.expire,
    required this.ip,
    required this.osCode,
    required this.osName,
    required this.osVersion,
    required this.clientType,
    required this.clientCode,
    required this.clientName,
    required this.clientVersion,
    required this.clientEngine,
    required this.clientEngineVersion,
    required this.deviceName,
    required this.deviceBrand,
    required this.deviceModel,
    required this.countryCode,
    required this.countryName,
  });
  factory QrToken.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      '\$createdAt': "",
      'secret': "",
      'url': "",
      'phrase': "",
      'status': "pending",
      'expire': "",
      'ip': "",
      'osCode': "",
      'osName': "",
      'osVersion': "",
      'clientType': "",
      'clientCode': "",
      'clientName': "",
      'clientVersion': "",
      'clientEngine': "",
      'clientEngineVersion': "",
      'deviceName': "",
      'deviceBrand': "",
      'deviceModel': "",
      'countryCode': "",
      'countryName': "",
      ...map,
    };

    return QrToken(
      $id: map['\$id'].toString(),
      $createdAt: map['\$createdAt'].toString(),
      secret: map['secret'].toString(),
      url: map['url'].toString(),
      phrase: map['phrase'].toString(),
      status: map['status'].toString(),
      expire: map['expire'].toString(),
      ip: map['ip'].toString(),
      osCode: map['osCode'].toString(),
      osName: map['osName'].toString(),
      osVersion: map['osVersion'].toString(),
      clientType: map['clientType'].toString(),
      clientCode: map['clientCode'].toString(),
      clientName: map['clientName'].toString(),
      clientVersion: map['clientVersion'].toString(),
      clientEngine: map['clientEngine'].toString(),
      clientEngineVersion: map['clientEngineVersion'].toString(),
      deviceName: map['deviceName'].toString(),
      deviceBrand: map['deviceBrand'].toString(),
      deviceModel: map['deviceModel'].toString(),
      countryCode: map['countryCode'].toString(),
      countryName: map['countryName'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "\$createdAt": $createdAt,
      "secret": secret,
      "url": url,
      "phrase": phrase,
      "status": status,
      "expire": expire,
      "ip": ip,
      "osCode": osCode,
      "osName": osName,
      "osVersion": osVersion,
      "clientType": clientType,
      "clientCode": clientCode,
      "clientName": clientName,
      "clientVersion": clientVersion,
      "clientEngine": clientEngine,
      "clientEngineVersion": clientEngineVersion,
      "deviceName": deviceName,
      "deviceBrand": deviceBrand,
      "deviceModel": deviceModel,
      "countryCode": countryCode,
      "countryName": countryName,
    };
  }
}
