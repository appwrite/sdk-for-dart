```dart
import 'package:dart_appwrite/dart_appwrite.dart';
import 'package:dart_appwrite/models.dart' as models;

Client client = Client()
    .setEndpoint('https://<REGION>.cloud.appwrite.io/v1') // Your API Endpoint
    .setProject('<YOUR_PROJECT_ID>') // Your project ID
    .setKey('<YOUR_API_KEY>'); // Your secret API key

Sandboxes sandboxes = Sandboxes(client);

models.SandboxProcessOutput result = await sandboxes.getProcessOutput(
    sandboxId: '<SANDBOX_ID>',
    processId: '<PROCESS_ID>',
    offset: 0, // (optional)
    wait: 0, // (optional)
);
```
