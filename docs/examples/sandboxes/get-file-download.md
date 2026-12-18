```dart
import 'dart:typed_data';
import 'package:dart_appwrite/dart_appwrite.dart';

Client client = Client()
    .setEndpoint('https://<REGION>.cloud.appwrite.io/v1') // Your API Endpoint
    .setProject('<YOUR_PROJECT_ID>') // Your project ID
    .setKey('<YOUR_API_KEY>'); // Your secret API key

Sandboxes sandboxes = Sandboxes(client);

Uint8List result = await sandboxes.getFileDownload(
    sandboxId: '<SANDBOX_ID>',
    path: '<PATH>',
);
```
