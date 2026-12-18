import 'enums.dart';
import 'client_stub.dart'
    if (dart.library.js_interop) 'client_browser.dart'
    if (dart.library.html) 'client_browser.dart'
    if (dart.library.io) 'client_io.dart';
import 'response.dart';
import 'stream_event.dart';
import 'upload_progress.dart';

/// [Client] that handles requests to Appwrite
abstract class Client {
  /// The size for chunked uploads in bytes.
  static const int chunkSize = 5 * 1024 * 1024;

  /// Holds configuration such as project.
  late Map<String, String> config;
  late String _endPoint;

  /// Appwrite endpoint.
  String get endPoint => _endPoint;

  /// Initializes a [Client].
  factory Client({
    String endPoint = 'https://cloud.appwrite.io/v1',
    bool selfSigned = false,
  }) =>
      createClient(endPoint: endPoint, selfSigned: selfSigned);

  /// Handle OAuth2 session creation.
  Future<String?> webAuth(Uri url);

  /// Set self signed to [status].
  ///
  /// If self signed is true, [Client] will ignore invalid certificates.
  /// This is helpful in environments where your Appwrite
  /// instance does not have a valid SSL certificate.
  Client setSelfSigned({bool status = true});

  /// Set the Appwrite endpoint.
  Client setEndpoint(String endPoint);

  /// Set Project
  ///
  /// Your project ID
  Client setProject(String value);

  /// Set Key
  ///
  /// Your secret API key
  Client setKey(String value);

  /// Set Organization
  ///
  /// Your organization ID
  Client setOrganization(String value);

  /// Set JWT
  ///
  /// Your secret JSON Web Token
  Client setJWT(String value);

  /// Set Bearer
  ///
  /// The OAuth access token to authenticate with
  Client setBearer(String value);

  /// Set Locale
  Client setLocale(String value);

  /// Set Environment
  ///
  /// The ID of the project environment to act in, alongside the project ID. Used with Appwrite Cloud projects that have environments.
  Client setEnvironment(String value);

  /// Set Session
  ///
  /// The user session to authenticate with
  Client setSession(String value);

  /// Set ForwardedUserAgent
  ///
  /// The user agent string of the client that made the request
  Client setForwardedUserAgent(String value);

  /// Set ForwardedIP
  ///
  /// The IP address of the client that made the request
  Client setForwardedIP(String value);

  /// Set Cookie
  ///
  /// The user cookie to authenticate with. Used by SDKs that forward an incoming Cookie header in server-side runtimes.
  Client setCookie(String value);

  /// Set ImpersonateUserId
  ///
  /// Impersonate a user by ID
  Client setImpersonateUserId(String value);

  /// Set ImpersonateUserEmail
  ///
  /// Impersonate a user by email
  Client setImpersonateUserEmail(String value);

  /// Set ImpersonateUserPhone
  ///
  /// Impersonate a user by phone
  Client setImpersonateUserPhone(String value);

  /// Add headers that should be sent with all API calls.
  Client addHeader(String key, String value);

  /// Get the current request headers.
  Map<String, String> getHeaders();

  /// Send a ping to project as part of onboarding.
  Future<String> ping();

  /// Upload a file in chunks.
  Future<Response> chunkedUpload({
    required String path,
    required Map<String, dynamic> params,
    required String paramName,
    required String idParamName,
    required Map<String, String> headers,
    Function(UploadProgress)? onProgress,
    ResponseType? responseType,
    HttpMethod method = HttpMethod.post,
  });

  /// Flatten builders and nested query-string lists for request params.
  dynamic flatten(dynamic value);

  /// Send the API request.
  Future<Response> call(
    HttpMethod method, {
    String path = '',
    Map<String, String> headers = const {},
    Map<String, dynamic> params = const {},
    ResponseType? responseType,
  });

  /// Send the API request to an endpoint that answers with server-sent
  /// events, and get each event as it arrives.
  ///
  /// The request is sent when the stream is listened to, and cancelling the
  /// subscription closes the connection. A refused request and an `error`
  /// event are stream errors of type `AppwriteException`.
  Stream<StreamEvent> stream(
    HttpMethod method, {
    String path = '',
    Map<String, String> headers = const {},
    Map<String, dynamic> params = const {},
  });
}
