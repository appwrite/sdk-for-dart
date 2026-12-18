import 'package:dart_appwrite/models.dart';
import 'package:test/test.dart';

void main() {
  group('QrToken', () {
    test('model', () {
      final model = QrToken(
        $id: "bb8ea5c16897e",
        $createdAt: "2020-10-15T06:38:00.000+00:00",
        secret: "",
        url: "https://example.com/approve?tokenId=bb8ea5c16897e",
        phrase: "Golden Fox",
        status: "pending",
        expire: "2020-10-15T06:38:00.000+00:00",
        ip: "127.0.0.1",
        osCode: "Mac",
        osName: "Mac",
        osVersion: "Mac",
        clientType: "browser",
        clientCode: "CM",
        clientName: "Chrome Mobile iOS",
        clientVersion: "84.0",
        clientEngine: "WebKit",
        clientEngineVersion: "605.1.15",
        deviceName: "smartphone",
        deviceBrand: "Google",
        deviceModel: "Nexus 5",
        countryCode: "US",
        countryName: "United States",
      );

      final map = model.toMap();
      final result = QrToken.fromMap(map);

      expect(result.$id, "bb8ea5c16897e");
      expect(result.$createdAt, "2020-10-15T06:38:00.000+00:00");
      expect(result.secret, "");
      expect(result.url, "https://example.com/approve?tokenId=bb8ea5c16897e");
      expect(result.phrase, "Golden Fox");
      expect(result.status, "pending");
      expect(result.expire, "2020-10-15T06:38:00.000+00:00");
      expect(result.ip, "127.0.0.1");
      expect(result.osCode, "Mac");
      expect(result.osName, "Mac");
      expect(result.osVersion, "Mac");
      expect(result.clientType, "browser");
      expect(result.clientCode, "CM");
      expect(result.clientName, "Chrome Mobile iOS");
      expect(result.clientVersion, "84.0");
      expect(result.clientEngine, "WebKit");
      expect(result.clientEngineVersion, "605.1.15");
      expect(result.deviceName, "smartphone");
      expect(result.deviceBrand, "Google");
      expect(result.deviceModel, "Nexus 5");
      expect(result.countryCode, "US");
      expect(result.countryName, "United States");
    });
  });
}
