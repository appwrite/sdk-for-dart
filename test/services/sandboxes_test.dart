import 'package:test/test.dart';
import 'package:mockito/mockito.dart';
import 'package:dart_appwrite/models.dart' as models;
import 'package:dart_appwrite/enums.dart' as enums;
import 'package:dart_appwrite/src/enums.dart';
import 'package:dart_appwrite/src/response.dart';
import 'dart:typed_data';
import 'package:dart_appwrite/dart_appwrite.dart';

class MockClient extends Mock implements Client {
  Map<String, String> config = {'project': 'testproject'};
  String endPoint = 'https://localhost/v1';

  @override
  Future<Response> call(
    HttpMethod? method, {
    String? path = '',
    Map<String, String>? headers = const {},
    Map<String, dynamic>? params = const {},
    ResponseType? responseType,
  }) async {
    return super.noSuchMethod(
      Invocation.method(#call, [method], {
        #path: path,
        #headers: headers,
        #params: params,
        #responseType: responseType,
      }),
      returnValue: Response(),
    );
  }

  @override
  Stream<StreamEvent> stream(
    HttpMethod? method, {
    String? path = '',
    Map<String, String>? headers = const {},
    Map<String, dynamic>? params = const {},
  }) {
    return super.noSuchMethod(
      Invocation.method(#stream, [method], {
        #path: path,
        #headers: headers,
        #params: params,
      }),
      returnValue: Stream<StreamEvent>.empty(),
    );
  }

  @override
  Future<String?> webAuth(Uri? url) async {
    return super.noSuchMethod(
      Invocation.method(#webAuth, [url]),
      returnValue: 'done',
    );
  }

  @override
  Future<Response> chunkedUpload({
    String? path,
    Map<String, dynamic>? params,
    String? paramName,
    String? idParamName,
    Map<String, String>? headers,
    Function(UploadProgress)? onProgress,
    ResponseType? responseType,
    HttpMethod? method = HttpMethod.post,
  }) async {
    return super.noSuchMethod(
      Invocation.method(#chunkedUpload, [], {
        #path: path,
        #params: params,
        #paramName: paramName,
        #idParamName: idParamName,
        #headers: headers,
        #method: method,
      }),
      returnValue: Response(data: {}),
    );
  }
}

void main() {
  group('Sandboxes test', () {
    late MockClient client;
    late Sandboxes sandboxes;

    setUp(() {
      client = MockClient();
      sandboxes = Sandboxes(client);
    });

    test('test method list()', () async {
      final Map<String, dynamic> data = {
        'total': 5,
        'sandboxes': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.list(
        queries: [],
        total: false,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/sandboxes",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "queries": isA<List>(),
        "total": false,
      });
      expect(response, isA<models.SandboxList>());
    });

    test('test method create()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'image': "universal",
        'specification': "s-1vcpu-1gb",
        'status': "ready",
        'url':
            "https://s-9f3c1a04b7e28d65f1024c8ba3e7d95f.sandboxes.appwrite.network",
        'timeout': 300,
        'idleTimeout': 900,
        'storage': 48211968,
      };

      when(
        client.call(
          HttpMethod.post,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.create(
        sandboxId: "<SANDBOX_ID>",
        specification: "specification",
        timeout: 1,
        idleTimeout: 1,
        variables: {},
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.post,
          path: "/sandboxes",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "sandboxId": "<SANDBOX_ID>",
        "specification": "specification",
        "timeout": 1,
        "idleTimeout": 1,
        "variables": isA<Map>(),
      });
      expect(response, isA<models.Sandbox>());
    });

    test('test method get()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'image': "universal",
        'specification': "s-1vcpu-1gb",
        'status': "ready",
        'url':
            "https://s-9f3c1a04b7e28d65f1024c8ba3e7d95f.sandboxes.appwrite.network",
        'timeout': 300,
        'idleTimeout': 900,
        'storage': 48211968,
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.get(
        sandboxId: "<SANDBOX_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/sandboxes/%3CSANDBOX_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
      expect(response, isA<models.Sandbox>());
    });

    test('test method delete()', () async {
      final data = '';

      when(
        client.call(
          HttpMethod.delete,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.delete(
        sandboxId: "<SANDBOX_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.delete,
          path: "/sandboxes/%3CSANDBOX_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
    });

    test('test method createExecution()', () async {
      final Map<String, dynamic> data = {
        'exitCode': 0,
        'stdout': "hello\n",
        'stderr': "",
        'truncated': true,
        'duration': 0.042,
      };

      when(
        client.call(
          HttpMethod.post,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.createExecution(
        sandboxId: "<SANDBOX_ID>",
        command: "<COMMAND>",
        timeout: 1,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.post,
          path: "/sandboxes/%3CSANDBOX_ID%3E/executions",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "command": "<COMMAND>",
        "timeout": 1,
      });
      expect(response, isA<models.SandboxExecution>());
    });

    test('test method listFiles()', () async {
      final Map<String, dynamic> data = {
        'total': 5,
        'files': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.listFiles(
        sandboxId: "<SANDBOX_ID>",
        path: "<PATH>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/sandboxes/%3CSANDBOX_ID%3E/files",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "path": "<PATH>",
      });
      expect(response, isA<models.SandboxFileList>());
    });

    test('test method createFile()', () async {
      final Map<String, dynamic> data = {
        'name': "index.js",
        'type': "file",
        'size': 1024,
      };

      when(
        client.chunkedUpload(
          path: anyNamed('path'),
          params: anyNamed('params'),
          paramName: anyNamed('paramName'),
          idParamName: anyNamed('idParamName'),
          headers: anyNamed('headers'),
          method: anyNamed('method'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.createFile(
        sandboxId: "<SANDBOX_ID>",
        path: "<PATH>",
        file: InputFile.fromPath(path: './image.png'),
      );
      final Map<String, dynamic> params = verify(
        client.chunkedUpload(
          path: "/sandboxes/%3CSANDBOX_ID%3E/files",
          params: captureAnyNamed('params'),
          paramName: anyNamed('paramName'),
          idParamName: anyNamed('idParamName'),
          headers: anyNamed('headers'),
          method: HttpMethod.post,
        ),
      ).captured.single;
      expect(params, {
        "path": "<PATH>",
        "file": isA<InputFile>(),
      });
      expect(response, isA<models.SandboxFile>());
    });

    test('test method deleteFile()', () async {
      final data = '';

      when(
        client.call(
          HttpMethod.delete,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.deleteFile(
        sandboxId: "<SANDBOX_ID>",
        path: "<PATH>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.delete,
          path: "/sandboxes/%3CSANDBOX_ID%3E/files",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "path": "<PATH>",
      });
    });

    test('test method getFileDownload()', () async {
      final Uint8List data = Uint8List.fromList([]);

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.getFileDownload(
        sandboxId: "<SANDBOX_ID>",
        path: "<PATH>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/sandboxes/%3CSANDBOX_ID%3E/files/download",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "path": "<PATH>",
      });
      expect(response, isA<Uint8List>());
    });

    test('test method createFork()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'image': "universal",
        'specification': "s-1vcpu-1gb",
        'status': "ready",
        'url':
            "https://s-9f3c1a04b7e28d65f1024c8ba3e7d95f.sandboxes.appwrite.network",
        'timeout': 300,
        'idleTimeout': 900,
        'storage': 48211968,
      };

      when(
        client.call(
          HttpMethod.post,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.createFork(
        sandboxId: "<SANDBOX_ID>",
        forkId: "<FORK_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.post,
          path: "/sandboxes/%3CSANDBOX_ID%3E/forks",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "forkId": "<FORK_ID>",
      });
      expect(response, isA<models.Sandbox>());
    });

    test('test method listPorts()', () async {
      final Map<String, dynamic> data = {
        'total': 5,
        'ports': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.listPorts(
        sandboxId: "<SANDBOX_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/sandboxes/%3CSANDBOX_ID%3E/ports",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
      expect(response, isA<models.SandboxPortList>());
    });

    test('test method createPort()', () async {
      final Map<String, dynamic> data = {
        'port': 3000,
        'listening': true,
        'exposed': true,
        'url': "https://4b1e9c07d2a35f86e0c1-3000.fra.appwrite.space",
      };

      when(
        client.call(
          HttpMethod.post,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.createPort(
        sandboxId: "<SANDBOX_ID>",
        port: 1,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.post,
          path: "/sandboxes/%3CSANDBOX_ID%3E/ports",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "port": 1,
      });
      expect(response, isA<models.SandboxPort>());
    });

    test('test method deletePort()', () async {
      final data = '';

      when(
        client.call(
          HttpMethod.delete,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.deletePort(
        sandboxId: "<SANDBOX_ID>",
        port: 1,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.delete,
          path: "/sandboxes/%3CSANDBOX_ID%3E/ports/1",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
    });

    test('test method listProcesses()', () async {
      final Map<String, dynamic> data = {
        'total': 5,
        'processes': [],
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.listProcesses(
        sandboxId: "<SANDBOX_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/sandboxes/%3CSANDBOX_ID%3E/processes",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
      expect(response, isA<models.SandboxProcessList>());
    });

    test('test method createProcess()', () async {
      final Map<String, dynamic> data = {
        '\$id': "1",
        'command': "npm run dev",
        'pty': true,
        'running': true,
        'cols': 80,
        'rows': 24,
        'startedAt': "2020-10-15T06:38:00.000+00:00",
      };

      when(
        client.call(
          HttpMethod.post,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.createProcess(
        sandboxId: "<SANDBOX_ID>",
        command: "<COMMAND>",
        pty: false,
        cols: 1,
        rows: 1,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.post,
          path: "/sandboxes/%3CSANDBOX_ID%3E/processes",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "command": "<COMMAND>",
        "pty": false,
        "cols": 1,
        "rows": 1,
      });
      expect(response, isA<models.SandboxProcess>());
    });

    test('test method getProcess()', () async {
      final Map<String, dynamic> data = {
        '\$id': "1",
        'command': "npm run dev",
        'pty': true,
        'running': true,
        'cols': 80,
        'rows': 24,
        'startedAt': "2020-10-15T06:38:00.000+00:00",
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.getProcess(
        sandboxId: "<SANDBOX_ID>",
        processId: "<PROCESS_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/sandboxes/%3CSANDBOX_ID%3E/processes/%3CPROCESS_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
      expect(response, isA<models.SandboxProcess>());
    });

    test('test method deleteProcess()', () async {
      final data = '';

      when(
        client.call(
          HttpMethod.delete,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.deleteProcess(
        sandboxId: "<SANDBOX_ID>",
        processId: "<PROCESS_ID>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.delete,
          path: "/sandboxes/%3CSANDBOX_ID%3E/processes/%3CPROCESS_ID%3E",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, isEmpty);
    });

    test('test method createProcessInput()', () async {
      final data = '';

      when(
        client.call(
          HttpMethod.post,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.createProcessInput(
        sandboxId: "<SANDBOX_ID>",
        processId: "<PROCESS_ID>",
        data: "<DATA>",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.post,
          path: "/sandboxes/%3CSANDBOX_ID%3E/processes/%3CPROCESS_ID%3E/input",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "data": "<DATA>",
      });
    });

    test('test method getProcessOutput()', () async {
      final Map<String, dynamic> data = {
        'data': "ready on port 3000\n",
        'offset': 0,
        'nextOffset': 19,
        'running': true,
      };

      when(
        client.call(
          HttpMethod.get,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.getProcessOutput(
        sandboxId: "<SANDBOX_ID>",
        processId: "<PROCESS_ID>",
        offset: 1,
        wait: 1,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.get,
          path: "/sandboxes/%3CSANDBOX_ID%3E/processes/%3CPROCESS_ID%3E/output",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "offset": 1,
        "wait": 1,
      });
      expect(response, isA<models.SandboxProcessOutput>());
    });

    test('test method updateProcessSize()', () async {
      final Map<String, dynamic> data = {
        '\$id': "1",
        'command': "npm run dev",
        'pty': true,
        'running': true,
        'cols': 80,
        'rows': 24,
        'startedAt': "2020-10-15T06:38:00.000+00:00",
      };

      when(
        client.call(
          HttpMethod.patch,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.updateProcessSize(
        sandboxId: "<SANDBOX_ID>",
        processId: "<PROCESS_ID>",
        cols: 1,
        rows: 1,
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.patch,
          path: "/sandboxes/%3CSANDBOX_ID%3E/processes/%3CPROCESS_ID%3E/size",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "cols": 1,
        "rows": 1,
      });
      expect(response, isA<models.SandboxProcess>());
    });

    test('test method updateStatus()', () async {
      final Map<String, dynamic> data = {
        '\$id': "5e5ea5c16897e",
        '\$createdAt': "2020-10-15T06:38:00.000+00:00",
        '\$updatedAt': "2020-10-15T06:38:00.000+00:00",
        'image': "universal",
        'specification': "s-1vcpu-1gb",
        'status': "ready",
        'url':
            "https://s-9f3c1a04b7e28d65f1024c8ba3e7d95f.sandboxes.appwrite.network",
        'timeout': 300,
        'idleTimeout': 900,
        'storage': 48211968,
      };

      when(
        client.call(
          HttpMethod.patch,
          path: anyNamed('path'),
          headers: anyNamed('headers'),
          params: anyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).thenAnswer((_) async => Response(data: data));

      final response = await sandboxes.updateStatus(
        sandboxId: "<SANDBOX_ID>",
        status: "stopped",
      );
      final Map<String, dynamic> params = verify(
        client.call(
          HttpMethod.patch,
          path: "/sandboxes/%3CSANDBOX_ID%3E/status",
          headers: anyNamed('headers'),
          params: captureAnyNamed('params'),
          responseType: anyNamed('responseType'),
        ),
      ).captured.single;
      expect(params, {
        "status": "stopped",
      });
      expect(response, isA<models.Sandbox>());
    });
  });
}
