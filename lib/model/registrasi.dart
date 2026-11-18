class Registrasi {
  int? code;
  bool? status;
  String? data;

  Registrasi({this.code, this.status, this.data});

  factory Registrasi.fromJson(Map<String, dynamic> obj) {
    return Registrasi(
      code: obj['code'] is int
          ? obj['code']
          : int.tryParse(obj['code']?.toString() ?? ''),
      status: obj['status'] == true || obj['status'] == 'true',
      data: obj['data']?.toString(),
    );
  }
}
