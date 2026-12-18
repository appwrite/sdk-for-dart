part of '../../models.dart';

/// Sandbox file
class SandboxFile implements Model {
  /// File or directory name.
  final String name;

  /// Entry type. Possible values: file, directory.
  final String type;

  /// File size in bytes.
  final int size;

  SandboxFile({
    required this.name,
    required this.type,
    required this.size,
  });
  factory SandboxFile.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'name': "",
      'type': "file",
      'size': 0,
      ...map,
    };

    return SandboxFile(
      name: map['name'].toString(),
      type: map['type'].toString(),
      size: map['size'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "type": type,
      "size": size,
    };
  }
}
