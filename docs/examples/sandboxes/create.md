```dart
import 'package:dart_appwrite/dart_appwrite.dart';
import 'package:dart_appwrite/models.dart' as models;

Client client = Client()
    .setEndpoint('https://<REGION>.cloud.appwrite.io/v1') // Your API Endpoint
    .setProject('<YOUR_PROJECT_ID>') // Your project ID
    .setKey('<YOUR_API_KEY>'); // Your secret API key

Sandboxes sandboxes = Sandboxes(client);

models.Sandbox result = await sandboxes.create(
    sandboxId: '<SANDBOX_ID>',
    specification: null, // (optional)
    timeout: 0, // (optional)
    idleTimeout: 60, // (optional)
    variables: {}, // (optional)
);
```
