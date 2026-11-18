class Produk {
  int? id;
  String? kodeProduk;
  String? namaProduk;
  int? hargaProduk;

  Produk({this.id, this.kodeProduk, this.namaProduk, this.hargaProduk});

  factory Produk.fromJson(Map<String, dynamic> obj) {
    int? parsedId;
    if (obj['id'] is int) {
      parsedId = obj['id'];
    } else if (obj['id'] is String) {
      parsedId = int.tryParse(obj['id']);
    }

    int? parsedHarga;
    if (obj['harga'] is int) {
      parsedHarga = obj['harga'];
    } else if (obj['harga'] is String) {
      parsedHarga = int.tryParse(obj['harga']);
    }

    return Produk(
      id: parsedId,
      kodeProduk: obj['kode_produk']?.toString(),
      namaProduk: obj['nama_produk']?.toString(),
      hargaProduk: parsedHarga,
    );
  }
}
