part of '../dart_appwrite.dart';

/// The Sandboxes service allows you to create isolated workspaces that run
/// commands and hold files.
class Sandboxes extends Service {
  Sandboxes(super.client);

  /// List the sandboxes of the project. URLs are left out of the list; get a
  /// sandbox to read its URL.
  Future<models.SandboxList> list({
    List<String>? queries,
    bool? total,
  }) async {
    final String apiPath = '/sandboxes';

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

    return models.SandboxList.fromMap(res.data);
  }

  /// Create an isolated sandbox and wait until it is ready. Every sandbox runs
  /// the same prepared image, with Node.js, Bun, Deno, Python, Go and Rust
  /// installed through mise, and the Appwrite CLI, git, gh and common build
  /// tools. Then run commands in it with create execution, manage its files, and
  /// start background processes and terminals. Variables are set in the
  /// environment of everything the sandbox runs. A sandbox is stopped after
  /// `idleTimeout` seconds without traffic: its files, including packages
  /// installed anywhere in it, are saved and the sandbox starts again on the
  /// next call that uses it. Running processes do not survive a stop.
  Future<models.Sandbox> create({
    required String sandboxId,
    String? specification,
    int? timeout,
    int? idleTimeout,
    Map? variables,
  }) async {
    final String apiPath = '/sandboxes';

    final Map<String, dynamic> apiParams = {
      'sandboxId': sandboxId,
      if (specification != null) 'specification': specification,
      if (timeout != null) 'timeout': timeout,
      if (idleTimeout != null) 'idleTimeout': idleTimeout,
      if (variables != null) 'variables': variables,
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

    return models.Sandbox.fromMap(res.data);
  }

  /// Get a sandbox by its unique ID, including its current status and URL. A
  /// sandbox removed by its idle timeout is no longer found.
  Future<models.Sandbox> get({
    required String sandboxId,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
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

    return models.Sandbox.fromMap(res.data);
  }

  /// Delete a sandbox, running or stopped. Its URL and the URLs of its exposed
  /// ports stop working immediately, and its files are discarded: a stopped
  /// sandbox's saved files can no longer be started from.
  Future delete({
    required String sandboxId,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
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

  /// Run a shell command in a sandbox and wait for it to exit. The command runs
  /// through `/bin/sh -c` in the workspace directory, with the sandbox's
  /// variables. One execution runs at a time per sandbox; for commands that
  /// should run alongside each other, keep running, or stream their output as it
  /// is written, start a process instead.
  Future<models.SandboxExecution> createExecution({
    required String sandboxId,
    required String command,
    int? timeout,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/executions'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
    );

    final Map<String, dynamic> apiParams = {
      'command': command,
      if (timeout != null) 'timeout': timeout,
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

    return models.SandboxExecution.fromMap(res.data);
  }

  /// List the files and directories in a directory of a sandbox's workspace.
  Future<models.SandboxFileList> listFiles({
    required String sandboxId,
    String? path,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/files'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
    );

    final Map<String, dynamic> apiParams = {
      if (path != null) 'path': path,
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

    return models.SandboxFileList.fromMap(res.data);
  }

  /// Upload a file into a sandbox's workspace, creating its parent directories
  /// and replacing a file already at the path. Files are limited to 5 MB; for
  /// larger files, download them from inside the sandbox with an execution.
  Future<models.SandboxFile> createFile({
    required String sandboxId,
    required String path,
    required InputFile file,
    Function(UploadProgress)? onProgress,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/files'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
    );

    final Map<String, dynamic> apiParams = {
      'path': path,
      'file': file,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'content-type': 'multipart/form-data',
      'accept': 'application/json',
    };

    String idParamName = '';
    final paramName = 'file';
    final res = await client.chunkedUpload(
      path: apiPath,
      params: apiParams,
      paramName: paramName,
      idParamName: idParamName,
      headers: apiHeaders,
      onProgress: onProgress,
      method: HttpMethod.post,
    );

    return models.SandboxFile.fromMap(res.data);
  }

  /// Delete a file from a sandbox's workspace. A directory is deleted with
  /// everything in it.
  Future deleteFile({
    required String sandboxId,
    required String path,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/files'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
    );

    final Map<String, dynamic> apiParams = {
      'path': path,
    };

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

  /// Download a file from a sandbox's workspace. Files are limited to 50 MB; for
  /// larger files, upload them from inside the sandbox with an execution.
  Future<Uint8List> getFileDownload({
    required String sandboxId,
    required String path,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/files/download'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
    );

    final Map<String, dynamic> apiParams = {
      'path': path,
    };

    final Map<String, String> apiHeaders = {
      'X-Appwrite-Project': client.config['project'] ?? '',
      'accept': '*/*',
    };

    final res = await client.call(
      HttpMethod.get,
      path: apiPath,
      params: apiParams,
      headers: apiHeaders,
      responseType: ResponseType.bytes,
    );
    return res.data;
  }

  /// Create a new sandbox from the files of an existing one, and wait until it
  /// is ready. The fork starts with every file the source sandbox has at the
  /// moment of the call, including packages installed anywhere in it, and runs
  /// with the same size, timeouts and variables. From then on the two are
  /// independent: changes in one never reach the other. A running source keeps
  /// running: its files are saved first, which pauses new requests to it for a
  /// moment. A stopped source is forked from the files it saved when it stopped.
  /// Running processes are not copied, and the fork gets its own URL and preview
  /// URLs.
  Future<models.Sandbox> createFork({
    required String sandboxId,
    String? forkId,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/forks'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
    );

    final Map<String, dynamic> apiParams = {
      if (forkId != null) 'forkId': forkId,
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

    return models.Sandbox.fromMap(res.data);
  }

  /// List a sandbox's ports: those something listens on, such as a dev server,
  /// and those exposed to the internet, each exposed one with its public URL.
  /// Nothing has to be declared: a server shows up as soon as it listens. A port
  /// is reachable from the internet only once it is exposed. Like an execution,
  /// this answers 409 while another execution runs.
  Future<models.SandboxPortList> listPorts({
    required String sandboxId,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/ports'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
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

    return models.SandboxPortList.fromMap(res.data);
  }

  /// Expose a port of a sandbox to the internet, such as a dev server's. The
  /// port gets its own public URL, which anyone can open, and which reaches only
  /// this port. A sandbox's ports are closed until exposed. Nothing has to
  /// listen on the port yet, and the URL stays the same while the sandbox is
  /// stopped and started again. Delete the port to close it.
  Future<models.SandboxPort> createPort({
    required String sandboxId,
    required int port,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/ports'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
    );

    final Map<String, dynamic> apiParams = {
      'port': port,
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

    return models.SandboxPort.fromMap(res.data);
  }

  /// Close an exposed port of a sandbox. Its URL stops working within seconds
  /// and is never handed out again: exposing the port again gives it a new URL.
  /// Whatever listens on the port keeps running inside the sandbox.
  Future deletePort({
    required String sandboxId,
    required int port,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/ports/{port}'
        .replaceAll(
          '{sandboxId}',
          _encodePath(sandboxId),
        )
        .replaceAll(
          '{port}',
          _encodePath(port),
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

  /// List the processes of a sandbox, running and exited. A sandbox keeps up to
  /// 32: the oldest exited ones are dropped to make room for new ones.
  Future<models.SandboxProcessList> listProcesses({
    required String sandboxId,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/processes'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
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

    return models.SandboxProcessList.fromMap(res.data);
  }

  /// Start a process in a sandbox that runs in the background, alongside
  /// executions and other processes: a dev server, a watcher, a long build. Read
  /// what it writes with get process output, send it input, and delete it to
  /// stop it.
  ///
  /// Set `pty` to run it on a terminal of `cols` by `rows`. Without a `command`,
  /// a terminal runs an interactive shell: type into it with create process
  /// input, draw its screen from get process output, and resize it with update
  /// process size.
  Future<models.SandboxProcess> createProcess({
    required String sandboxId,
    String? command,
    bool? pty,
    int? cols,
    int? rows,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/processes'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
    );

    final Map<String, dynamic> apiParams = {
      if (command != null) 'command': command,
      if (pty != null) 'pty': pty,
      if (cols != null) 'cols': cols,
      if (rows != null) 'rows': rows,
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

    return models.SandboxProcess.fromMap(res.data);
  }

  /// Get a process of a sandbox, including whether it is still running and its
  /// exit code once it has exited.
  Future<models.SandboxProcess> getProcess({
    required String sandboxId,
    required String processId,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    if (processId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "processId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/processes/{processId}'
        .replaceAll(
          '{sandboxId}',
          _encodePath(sandboxId),
        )
        .replaceAll(
          '{processId}',
          _encodePath(processId),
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

    return models.SandboxProcess.fromMap(res.data);
  }

  /// Delete a process from a sandbox. A running process is killed first,
  /// together with everything it started. Its output can no longer be read
  /// afterwards.
  Future deleteProcess({
    required String sandboxId,
    required String processId,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    if (processId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "processId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/processes/{processId}'
        .replaceAll(
          '{sandboxId}',
          _encodePath(sandboxId),
        )
        .replaceAll(
          '{processId}',
          _encodePath(processId),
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

  /// Send input to a running process: written to its stdin, or typed into its
  /// terminal, where control characters such as `\u0003` for Ctrl+C reach it as
  /// keystrokes. Include the newline to submit a line.
  Future createProcessInput({
    required String sandboxId,
    required String processId,
    required String data,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    if (processId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "processId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/processes/{processId}/input'
        .replaceAll(
          '{sandboxId}',
          _encodePath(sandboxId),
        )
        .replaceAll(
          '{processId}',
          _encodePath(processId),
        );

    final Map<String, dynamic> apiParams = {
      'data': data,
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

    return res.data;
  }

  /// Read what a process has written since `offset`, stdout and stderr together
  /// in the order written. With `wait`, the request waits up to that many
  /// seconds for output when there is none yet, so calling it in a loop from
  /// `nextOffset` streams the output as it is written. Once `running` is false
  /// and `data` is empty, everything has been read.
  Future<models.SandboxProcessOutput> getProcessOutput({
    required String sandboxId,
    required String processId,
    int? offset,
    int? wait,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    if (processId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "processId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/processes/{processId}/output'
        .replaceAll(
          '{sandboxId}',
          _encodePath(sandboxId),
        )
        .replaceAll(
          '{processId}',
          _encodePath(processId),
        );

    final Map<String, dynamic> apiParams = {
      if (offset != null) 'offset': offset,
      if (wait != null) 'wait': wait,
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

    return models.SandboxProcessOutput.fromMap(res.data);
  }

  /// Resize the terminal of a running process, for example when the window
  /// showing it is resized. Programs running on it are told of the new size.
  Future<models.SandboxProcess> updateProcessSize({
    required String sandboxId,
    required String processId,
    required int cols,
    required int rows,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    if (processId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "processId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/processes/{processId}/size'
        .replaceAll(
          '{sandboxId}',
          _encodePath(sandboxId),
        )
        .replaceAll(
          '{processId}',
          _encodePath(processId),
        );

    final Map<String, dynamic> apiParams = {
      'cols': cols,
      'rows': rows,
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

    return models.SandboxProcess.fromMap(res.data);
  }

  /// Stop or start a sandbox. Stopping saves every file in the sandbox,
  /// including packages installed anywhere in it, then frees its compute. A stop
  /// answers at once with the sandbox `stopping`, and it becomes `stopped` when
  /// its files are saved; it cannot be started again until then. If the save
  /// fails, the sandbox keeps running and returns to `ready`. A stopped sandbox
  /// does not count toward your plan's running sandboxes. Starting brings it
  /// back with its files, variables and preview URLs, at a new sandbox URL.
  /// Running processes do not survive a stop. A stopped sandbox also starts by
  /// itself on the next call that runs a command, starts a process or works on
  /// its files. Calls on an existing process, and listing processes or ports,
  /// never start it: a stopped sandbox has no processes and no listening ports.
  Future<models.Sandbox> updateStatus({
    required String sandboxId,
    required String status,
  }) async {
    if (sandboxId.isEmpty) {
      throw AppwriteException(
        'Missing required parameter: "sandboxId"',
      );
    }

    final String apiPath = '/sandboxes/{sandboxId}/status'.replaceAll(
      '{sandboxId}',
      _encodePath(sandboxId),
    );

    final Map<String, dynamic> apiParams = {
      'status': status,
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

    return models.Sandbox.fromMap(res.data);
  }
}
