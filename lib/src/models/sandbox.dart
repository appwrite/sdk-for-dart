part of '../../models.dart';

/// Sandbox
class Sandbox implements Model {
  /// Sandbox ID.
  final String $id;

  /// Sandbox creation date in ISO 8601 format.
  final String $createdAt;

  /// Sandbox update date in ISO 8601 format.
  final String $updatedAt;

  /// Image the sandbox runs.
  final String image;

  /// CPU and memory size of the sandbox.
  final String specification;

  /// Sandbox status. Possible values: creating, ready, failed, stopping, stopped, starting, deleting. A stopped sandbox keeps its files and starts again on the next call that uses it.
  final String status;

  /// URL the sandbox serves its own exec, files and processes API on, for direct access without going through Appwrite. Anyone holding it can run commands in the sandbox, so treat it as a secret. Empty in lists, and until the sandbox is ready.
  final String url;

  /// Maximum duration of one request to the sandbox URL, in seconds. 0 means no limit.
  final int timeout;

  /// Seconds without traffic after which the sandbox is stopped.
  final int idleTimeout;

  /// When the sandbox was last stopped, in ISO 8601 format. Empty while it runs.
  final String? stoppedAt;

  /// Size in bytes of the files the sandbox saved when it last stopped.
  final int storage;

  Sandbox({
    required this.$id,
    required this.$createdAt,
    required this.$updatedAt,
    required this.image,
    required this.specification,
    required this.status,
    required this.url,
    required this.timeout,
    required this.idleTimeout,
    this.stoppedAt,
    required this.storage,
  });
  factory Sandbox.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      '\$createdAt': "",
      '\$updatedAt': "",
      'image': "",
      'specification': "",
      'status': "",
      'url': "",
      'timeout': 0,
      'idleTimeout': 0,
      'storage': 0,
      ...map,
    };

    return Sandbox(
      $id: map['\$id'].toString(),
      $createdAt: map['\$createdAt'].toString(),
      $updatedAt: map['\$updatedAt'].toString(),
      image: map['image'].toString(),
      specification: map['specification'].toString(),
      status: map['status'].toString(),
      url: map['url'].toString(),
      timeout: map['timeout'],
      idleTimeout: map['idleTimeout'],
      stoppedAt: map['stoppedAt']?.toString(),
      storage: map['storage'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "\$createdAt": $createdAt,
      "\$updatedAt": $updatedAt,
      "image": image,
      "specification": specification,
      "status": status,
      "url": url,
      "timeout": timeout,
      "idleTimeout": idleTimeout,
      "stoppedAt": stoppedAt,
      "storage": storage,
    };
  }
}
