part of '../../models.dart';

/// Sandbox port
class SandboxPort implements Model {
  /// TCP port in the sandbox.
  final int port;

  /// Whether something in the sandbox listens on the port, such as a dev server. Reported when ports are listed; false when a port is exposed.
  final bool listening;

  /// Whether the port is reachable from the internet at its URL.
  final bool exposed;

  /// Public URL of an exposed port. Anyone with it can open the port, and only this port: it never grants access to commands in the sandbox. Empty when the port is not exposed.
  final String url;

  SandboxPort({
    required this.port,
    required this.listening,
    required this.exposed,
    required this.url,
  });
  factory SandboxPort.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'port': 0,
      'listening': false,
      'exposed': false,
      'url': "",
      ...map,
    };

    return SandboxPort(
      port: map['port'],
      listening: map['listening'],
      exposed: map['exposed'],
      url: map['url'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "port": port,
      "listening": listening,
      "exposed": exposed,
      "url": url,
    };
  }
}
