part of '../../models.dart';

/// Sandbox files list
class SandboxFileList implements Model {
  /// Total number of files that matched your query.
  final int total;

  /// List of files.
  final List<SandboxFile> files;

  SandboxFileList({
    required this.total,
    required this.files,
  });
  factory SandboxFileList.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'total': 0,
      'files': [],
      ...map,
    };

    return SandboxFileList(
      total: map['total'],
      files: List<SandboxFile>.from(
        map['files'].map((p) => SandboxFile.fromMap(p)),
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "total": total,
      "files": files.map((p) => p.toMap()).toList(),
    };
  }
}
