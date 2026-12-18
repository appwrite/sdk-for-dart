```dart
import 'package:dart_appwrite/dart_appwrite.dart';
import 'package:dart_appwrite/models.dart' as models;

Client client = Client()
    .setEndpoint('https://<REGION>.cloud.appwrite.io/v1') // Your API Endpoint
    .setProject('<YOUR_PROJECT_ID>') // Your project ID
    .setKey('<YOUR_API_KEY>'); // Your secret API key

Logs logs = Logs(client);

models.RuntimeLogList result = await logs.list(
    resourceType: 'functions', // (optional)
    resourceId: '<RESOURCE_ID>', // (optional)
    queries: [], // (optional)
    total: false, // (optional)
);
```
