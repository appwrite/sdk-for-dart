part of '../../models.dart';

/// QR Token Approval
class QrTokenApproval implements Model {
  /// QR token ID.
  final String tokenId;

  /// QR token status. Possible values are: `pending`, `approved`, `rejected`, or `expired`.
  final String status;

  /// ID of the user who approved the token. Empty unless the token is approved.
  final String userId;

  QrTokenApproval({
    required this.tokenId,
    required this.status,
    required this.userId,
  });
  factory QrTokenApproval.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'tokenId': "",
      'status': "pending",
      'userId': "",
      ...map,
    };

    return QrTokenApproval(
      tokenId: map['tokenId'].toString(),
      status: map['status'].toString(),
      userId: map['userId'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "tokenId": tokenId,
      "status": status,
      "userId": userId,
    };
  }
}
