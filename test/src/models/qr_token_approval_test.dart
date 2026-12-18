import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('QrTokenApproval', () {
    test('model', () {
      final model = QrTokenApproval(
        tokenId: "bb8ea5c16897e",
        status: "approved",
        userId: "5e5ea5c168bb8",
      );

      final map = model.toMap();
      final result = QrTokenApproval.fromMap(map);

      expect(result.tokenId, "bb8ea5c16897e");
      expect(result.status, "approved");
      expect(result.userId, "5e5ea5c168bb8");
    });
  });
}
