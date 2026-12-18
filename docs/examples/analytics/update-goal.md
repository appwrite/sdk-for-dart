```dart
import 'package:dart_appwrite/dart_appwrite.dart';
import 'package:dart_appwrite/models.dart' as models;
import 'package:dart_appwrite/enums.dart' as enums;

Client client = Client()
    .setEndpoint('https://<REGION>.cloud.appwrite.io/v1') // Your API Endpoint
    .setProject('<YOUR_PROJECT_ID>') // Your project ID
    .setKey('<YOUR_API_KEY>'); // Your secret API key

Analytics analytics = Analytics(client);

models.AnalyticsGoal result = await analytics.updateGoal(
    propertyId: '<PROPERTY_ID>',
    goalId: '<GOAL_ID>',
    name: '<NAME>', // (optional)
    type: enums.AnalyticsGoalType.event, // (optional)
    eventName: '<EVENT_NAME>', // (optional)
    pagePath: '<PAGE_PATH>', // (optional)
    queries: [], // (optional)
);
```
