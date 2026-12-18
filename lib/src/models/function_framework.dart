part of '../../models.dart';

/// Function Framework
class FunctionFramework implements Model {
  /// Framework key.
  final String key;

  /// Framework name.
  final String name;

  /// Runtimes the framework can run on.
  final List<String> runtimes;

  /// Default entrypoint: the file that starts the app.
  final String entrypoint;

  /// Default build command.
  final String installCommand;

  FunctionFramework({
    required this.key,
    required this.name,
    required this.runtimes,
    required this.entrypoint,
    required this.installCommand,
  });
  factory FunctionFramework.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'key': "",
      'name': "",
      'runtimes': [],
      'entrypoint': "",
      'installCommand': "",
      ...map,
    };

    return FunctionFramework(
      key: map['key'].toString(),
      name: map['name'].toString(),
      runtimes: List.from(map['runtimes'] ?? []),
      entrypoint: map['entrypoint'].toString(),
      installCommand: map['installCommand'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "key": key,
      "name": name,
      "runtimes": runtimes,
      "entrypoint": entrypoint,
      "installCommand": installCommand,
    };
  }
}
