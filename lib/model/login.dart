class Login {
  int? code;
  bool? status;
  String? token;
  int? userID;
  String? userEmail;

  Login({this.code, this.status, this.token, this.userID, this.userEmail});

  factory Login.fromJson(Map<String, dynamic> obj) {
    Map<String, dynamic>? dataMap;
    if (obj['data'] != null && obj['data'] is Map) {
      dataMap = Map<String, dynamic>.from(obj['data'] as Map);
    }

    var user = dataMap != null ? dataMap['user'] : null;
    var rawId = user != null ? user['id'] : null;
    int? parsedId;
    if (rawId is int) {
      parsedId = rawId;
    } else if (rawId is String) {
      parsedId = int.tryParse(rawId);
    }

    return Login(
      code: obj['code'] is int ? obj['code'] : int.tryParse(obj['code']?.toString() ?? ''),
      status: obj['status'] == true || obj['status'] == 'true',
      token: dataMap != null ? dataMap['token'] : null,
      userID: parsedId,
      userEmail: user != null ? user['email'] : null,
    );
  }
}
