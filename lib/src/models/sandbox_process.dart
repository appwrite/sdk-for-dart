part of '../../models.dart';

/// Sandbox process
class SandboxProcess implements Model {
  /// Process ID, unique within its sandbox.
  final String $id;

  /// Command the process runs. Empty for a terminal running an interactive shell.
  final String command;

  /// Whether the process runs on a terminal.
  final bool pty;

  /// Whether the process is still running.
  final bool running;

  /// Exit code once the process has exited, 128 plus the signal number when a signal killed it. Null while it runs.
  final int? exitCode;

  /// Terminal width in columns. 0 without a terminal.
  final int cols;

  /// Terminal height in rows. 0 without a terminal.
  final int rows;

  /// Process start date in ISO 8601 format.
  final String startedAt;

  /// Process exit date in ISO 8601 format. Null while it runs.
  final String? endedAt;

  SandboxProcess({
    required this.$id,
    required this.command,
    required this.pty,
    required this.running,
    this.exitCode,
    required this.cols,
    required this.rows,
    required this.startedAt,
    this.endedAt,
  });
  factory SandboxProcess.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      'command': "",
      'pty': false,
      'running': false,
      'cols': 0,
      'rows': 0,
      'startedAt': "",
      ...map,
    };

    return SandboxProcess(
      $id: map['\$id'].toString(),
      command: map['command'].toString(),
      pty: map['pty'],
      running: map['running'],
      exitCode: map['exitCode'],
      cols: map['cols'],
      rows: map['rows'],
      startedAt: map['startedAt'].toString(),
      endedAt: map['endedAt']?.toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "command": command,
      "pty": pty,
      "running": running,
      "exitCode": exitCode,
      "cols": cols,
      "rows": rows,
      "startedAt": startedAt,
      "endedAt": endedAt,
    };
  }
}
