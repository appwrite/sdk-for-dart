import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import 'client_mixin.dart';
import 'client_base.dart';
import 'enums.dart';
import 'exception.dart';
import 'response.dart';
import 'input_file.dart';
import 'stream_event.dart';
import 'upload_progress.dart';

ClientBase createClient({
  required String endPoint,
  required bool selfSigned,
}) =>
    ClientIO(
      endPoint: endPoint,
      selfSigned: selfSigned,
    );

class ClientIO extends ClientBase with ClientMixin {
  static const int chunkSize = 5 * 1024 * 1024;
  String _endPoint;
  Map<String, String>? _headers;
  @override
  late Map<String, String> config;
  late http.Client _httpClient;
  late HttpClient _nativeClient;

  ClientIO({
    String endPoint = 'https://cloud.appwrite.io/v1',
    bool selfSigned = false,
  }) : _endPoint = endPoint {
    _nativeClient = HttpClient()
      ..badCertificateCallback =
          ((X509Certificate cert, String host, int port) => selfSigned);
    _httpClient = IOClient(_nativeClient);
    _endPoint = endPoint;
    _headers = {
      'content-type': 'application/json',
      'x-sdk-name': 'Dart',
      'x-sdk-platform': 'server',
      'x-sdk-language': 'dart',
      'x-sdk-version': '33.0.0',
      'user-agent':
          'AppwriteDartSDK/33.0.0 (${Platform.operatingSystem}; ${Platform.operatingSystemVersion})',
      'X-Appwrite-Response-Format': '2.8.1',
    };

    config = {};

    assert(_endPoint.startsWith(RegExp("http://|https://")),
        "endPoint $_endPoint must start with 'http'");
  }

  @override
  String get endPoint => _endPoint;

  /// Your project ID
  @override
  ClientIO setProject(value) {
    config['project'] = value;
    return this;
  }

  /// Your secret API key
  @override
  ClientIO setKey(value) {
    config['key'] = value;
    addHeader('X-Appwrite-Key', value);
    return this;
  }

  /// Your organization ID
  @override
  ClientIO setOrganization(value) {
    config['organization'] = value;
    addHeader('X-Appwrite-Organization', value);
    return this;
  }

  /// Your secret JSON Web Token
  @override
  ClientIO setJWT(value) {
    config['jWT'] = value;
    addHeader('X-Appwrite-JWT', value);
    return this;
  }

  /// The OAuth access token to authenticate with
  @override
  ClientIO setBearer(value) {
    config['bearer'] = value;
    addHeader('Authorization', 'Bearer $value');
    return this;
  }

  @override
  ClientIO setLocale(value) {
    config['locale'] = value;
    addHeader('X-Appwrite-Locale', value);
    return this;
  }

  /// The ID of the project environment to act in, alongside the project ID. Used with Appwrite Cloud projects that have environments.
  @override
  ClientIO setEnvironment(value) {
    config['environment'] = value;
    addHeader('X-Appwrite-Environment', value);
    return this;
  }

  /// The user session to authenticate with
  @override
  ClientIO setSession(value) {
    config['session'] = value;
    addHeader('X-Appwrite-Session', value);
    return this;
  }

  /// The user agent string of the client that made the request
  @override
  ClientIO setForwardedUserAgent(value) {
    config['forwardedUserAgent'] = value;
    addHeader('X-Forwarded-User-Agent', value);
    return this;
  }

  /// The IP address of the client that made the request
  @override
  ClientIO setForwardedIP(value) {
    config['forwardedIP'] = value;
    addHeader('X-Forwarded-IP', value);
    return this;
  }

  /// The user cookie to authenticate with. Used by SDKs that forward an incoming Cookie header in server-side runtimes.
  @override
  ClientIO setCookie(value) {
    config['cookie'] = value;
    addHeader('Cookie', value);
    return this;
  }

  /// Impersonate a user by ID
  @override
  ClientIO setImpersonateUserId(value) {
    config['impersonateUserId'] = value;
    addHeader('X-Appwrite-Impersonate-User-Id', value);
    return this;
  }

  /// Impersonate a user by email
  @override
  ClientIO setImpersonateUserEmail(value) {
    config['impersonateUserEmail'] = value;
    addHeader('X-Appwrite-Impersonate-User-Email', value);
    return this;
  }

  /// Impersonate a user by phone
  @override
  ClientIO setImpersonateUserPhone(value) {
    config['impersonateUserPhone'] = value;
    addHeader('X-Appwrite-Impersonate-User-Phone', value);
    return this;
  }

  @override
  ClientIO setSelfSigned({bool status = true}) {
    _nativeClient.badCertificateCallback =
        ((X509Certificate cert, String host, int port) => status);
    return this;
  }

  @override
  ClientIO setEndpoint(String endPoint) {
    if (!endPoint.startsWith('http://') && !endPoint.startsWith('https://')) {
      throw AppwriteException('Invalid endpoint URL: $endPoint');
    }

    _endPoint = endPoint;
    return this;
  }

  @override
  ClientIO addHeader(String key, String value) {
    _headers![key] = value;
    return this;
  }

  @override
  Map<String, String> getHeaders() {
    return Map<String, String>.from(_headers!);
  }

  @override
  Future<Response> chunkedUpload({
    required String path,
    required Map<String, dynamic> params,
    required String paramName,
    required String idParamName,
    required Map<String, String> headers,
    Function(UploadProgress)? onProgress,
    ResponseType? responseType,
    HttpMethod method = HttpMethod.post,
  }) async {
    if (params[paramName] == null) {
      return call(
        method,
        path: path,
        params: params,
        headers: headers,
        responseType: responseType,
      );
    }

    InputFile file = params[paramName];
    if (file.path == null && file.bytes == null) {
      throw AppwriteException("File path or bytes must be provided");
    }

    int size = 0;
    if (file.bytes != null) {
      size = file.bytes!.length;
    }

    File? iofile;

    if (file.path != null) {
      iofile = File(file.path!);
      size = await iofile.length();
    }

    late Response res;
    if (size <= chunkSize || responseType == ResponseType.plain) {
      if (file.path != null) {
        params[paramName] = await http.MultipartFile.fromPath(
            paramName, file.path!,
            filename: file.filename);
      } else {
        params[paramName] = http.MultipartFile.fromBytes(paramName, file.bytes!,
            filename: file.filename);
      }
      return call(
        method,
        path: path,
        params: params,
        headers: headers,
        responseType: responseType,
      );
    }

    var offset = 0;
    String? uploadId;
    if (idParamName.isNotEmpty && params[idParamName] != null) {
      final idValue = params[idParamName].toString();
      if (idValue == '.' || idValue == '..') {
        throw AppwriteException('Path parameter cannot be "." or ".."');
      }
      //make a request to check if a file already exists
      try {
        res = await call(
          HttpMethod.get,
          path: '$path/${Uri.encodeComponent(idValue)}',
          headers: headers,
        );
        final int chunksUploaded = res.data['chunksUploaded'] as int;
        offset = chunksUploaded * chunkSize;
        uploadId = res.data['\$id'] ?? params[idParamName]?.toString();
      } on AppwriteException catch (_) {}
    }

    if (offset >= size) {
      return res;
    }

    final totalChunks = (size / chunkSize).ceil();

    Future<Response> uploadChunk(int index, int start, int end, String? id,
        [RandomAccessFile? raf]) async {
      List<int> chunk = [];
      if (file.bytes != null) {
        chunk = file.bytes!.getRange(start, end).toList();
      } else {
        if (raf != null) {
          await raf.setPosition(start);
          chunk = await raf.read(end - start);
        } else {
          final chunkFile = await iofile!.open(mode: FileMode.read);
          try {
            await chunkFile.setPosition(start);
            chunk = await chunkFile.read(end - start);
          } finally {
            await chunkFile.close();
          }
        }
      }

      final chunkParams = Map<String, dynamic>.from(params);
      chunkParams[paramName] = http.MultipartFile.fromBytes(
        paramName,
        chunk,
        filename: file.filename,
      );
      final chunkHeaders = Map<String, String>.from(headers);
      if (id != null && id.isNotEmpty) {
        chunkHeaders['x-appwrite-id'] = id;
      }
      chunkHeaders['content-range'] = 'bytes $start-${end - 1}/$size';

      return call(
        method,
        path: path,
        headers: chunkHeaders,
        params: chunkParams,
      );
    }

    final firstStart = offset;
    final firstEnd = min(firstStart + chunkSize, size);
    final firstIndex = firstStart ~/ chunkSize;
    res = await uploadChunk(firstIndex, firstStart, firstEnd, uploadId);
    uploadId = res.data['\$id'] ?? uploadId;

    var completedChunks = firstIndex + 1;
    var uploadedBytes = firstEnd;
    var lastResponse = res;
    Response? finalResponse;

    bool isUploadComplete(Response response) {
      final chunksUploaded = response.data['chunksUploaded'];
      final chunksTotal = response.data['chunksTotal'] ?? totalChunks;
      return chunksUploaded is num &&
          chunksTotal is num &&
          chunksUploaded >= chunksTotal;
    }

    final progress = UploadProgress(
      $id: uploadId ?? '',
      progress: min(uploadedBytes, size) / size * 100,
      sizeUploaded: min(uploadedBytes, size),
      chunksTotal: totalChunks,
      chunksUploaded: completedChunks,
    );
    onProgress?.call(progress);

    final chunks = <Map<String, int>>[];
    for (var start = firstEnd; start < size; start += chunkSize) {
      final end = min(start + chunkSize, size);
      chunks.add({
        'index': start ~/ chunkSize,
        'start': start,
        'end': end,
      });
    }

    var nextChunk = 0;
    Future<void> uploadNext() async {
      final raf =
          file.bytes == null ? await iofile!.open(mode: FileMode.read) : null;
      try {
        while (nextChunk < chunks.length) {
          final chunk = chunks[nextChunk++];
          final chunkResponse = await uploadChunk(
            chunk['index']!,
            chunk['start']!,
            chunk['end']!,
            uploadId,
            raf,
          );
          completedChunks++;
          uploadedBytes += chunk['end']! - chunk['start']!;
          lastResponse = chunkResponse;
          if (isUploadComplete(chunkResponse)) {
            finalResponse = chunkResponse;
          }

          final progress = UploadProgress(
            $id: uploadId ?? '',
            progress: min(uploadedBytes, size) / size * 100,
            sizeUploaded: min(uploadedBytes, size),
            chunksTotal: totalChunks,
            chunksUploaded: completedChunks,
          );
          onProgress?.call(progress);
        }
      } finally {
        await raf?.close();
      }
    }

    final concurrency = min(8, chunks.length);
    await Future.wait(List.generate(concurrency, (_) => uploadNext()));

    return finalResponse ?? lastResponse;
  }

  @override
  Future<String?> webAuth(Uri url) async {
    final request = http.Request('GET', url);
    request.followRedirects = false;
    final response = await _httpClient.send(request);
    return response.headers['location'];
  }

  @override
  Future<Response> call(
    HttpMethod method, {
    String path = '',
    Map<String, String> headers = const {},
    Map<String, dynamic> params = const {},
    ResponseType? responseType,
  }) async {
    late http.Response res;
    http.BaseRequest request = prepareRequest(
      method,
      uri: Uri.parse(_endPoint + path),
      headers: {..._headers!, ...headers},
      params: params,
    );
    // Not followed: a redirect would carry the API key wherever it points.
    request.followRedirects = false;

    try {
      final streamedResponse = await _httpClient.send(request);
      res = await toResponse(streamedResponse);
      return prepareResponse(
        res,
        responseType: responseType,
      );
    } catch (e) {
      if (e is AppwriteException) {
        rethrow;
      }
      throw AppwriteException(e.toString());
    }
  }

  @override
  Stream<StreamEvent> stream(
    HttpMethod method, {
    String path = '',
    Map<String, String> headers = const {},
    Map<String, dynamic> params = const {},
  }) {
    return streamEvents((cancelled) {
      final request = prepareRequest(
        method,
        uri: Uri.parse(_endPoint + path),
        headers: {..._headers!, ...headers},
        params: params,
        abortTrigger: cancelled,
      );
      // Not followed: a redirect would carry the API key wherever it points.
      request.followRedirects = false;

      return _httpClient.send(request);
    });
  }
}
