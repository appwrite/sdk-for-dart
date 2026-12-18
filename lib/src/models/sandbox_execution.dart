part of '../../models.dart';

/// Sandbox execution
class SandboxExecution implements Model {
  /// Exit code of the command. 124 when the timeout killed it.
  final int exitCode;

  /// Standard output of the command, up to 1 MiB.
  final String stdout;

  /// Standard error of the command, up to 1 MiB.
  final String stderr;

  /// Whether stdout or stderr went past 1 MiB and was cut. Write large output to a file, or run the command as a process and read its output.
  final bool truncated;

  /// How long the command ran, in seconds.
  final double duration;

  SandboxExecution({
    required this.exitCode,
    required this.stdout,
    required this.stderr,
    required this.truncated,
    required this.duration,
  });
  factory SandboxExecution.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'exitCode': 0,
      'stdout': "",
      'stderr': "",
      'truncated': false,
      'duration': 0,
      ...map,
    };

    return SandboxExecution(
      exitCode: map['exitCode'],
      stdout: map['stdout'].toString(),
      stderr: map['stderr'].toString(),
      truncated: map['truncated'],
      duration: map['duration'].toDouble(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "exitCode": exitCode,
      "stdout": stdout,
      "stderr": stderr,
      "truncated": truncated,
      "duration": duration,
    };
  }
}
