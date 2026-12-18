part of '../../models.dart';

/// Sandbox process output
class SandboxProcessOutput implements Model {
  /// Output written since `offset`, stdout and stderr in the order written. For a terminal, the raw screen output including escape sequences.
  final String data;

  /// Byte offset `data` starts at. Later than the offset asked for when that output is no longer kept: a sandbox keeps the last 1 MiB of each process&#039;s output.
  final int offset;

  /// Byte offset to read from next.
  final int nextOffset;

  /// Whether the process is still running. Once false and `data` is empty, all output has been read.
  final bool running;

  /// Exit code once the process has exited. Null while it runs.
  final int? exitCode;

  SandboxProcessOutput({
    required this.data,
    required this.offset,
    required this.nextOffset,
    required this.running,
    this.exitCode,
  });
  factory SandboxProcessOutput.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'data': "",
      'offset': 0,
      'nextOffset': 0,
      'running': false,
      ...map,
    };

    return SandboxProcessOutput(
      data: map['data'].toString(),
      offset: map['offset'],
      nextOffset: map['nextOffset'],
      running: map['running'],
      exitCode: map['exitCode'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "data": data,
      "offset": offset,
      "nextOffset": nextOffset,
      "running": running,
      "exitCode": exitCode,
    };
  }
}
