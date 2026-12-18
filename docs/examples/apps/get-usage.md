```dart
import 'package:dart_appwrite/dart_appwrite.dart';
import 'package:dart_appwrite/models.dart' as models;
import 'package:dart_appwrite/enums.dart' as enums;

Client client = Client()
    .setEndpoint('https://<REGION>.cloud.appwrite.io/v1') // Your API Endpoint
    .setProject('<YOUR_PROJECT_ID>') // Your project ID
    .setSession(''); // The user session to authenticate with

Apps apps = Apps(client);

models.UsageApp result = await apps.getUsage(
    appId: '<APP_ID>',
    range: enums.UsageRange.twentyFourHours, // (optional)
);
```
