# toko-api

REST API untuk aplikasi Flutter Toko Kita (Praktikum Pemrograman Mobile, Modul 4).

| | |
|---|---|
| **Nama** | Talitha Maharani Nashier |
| **NIM** | H1D024098 |
| **Shift** | H (Lama) / D (Baru) |

CodeIgniter 4, PHP 8.2, MySQL (XAMPP).

## Menjalankan

1. Jalankan Apache dan MySQL lewat XAMPP Control Panel.
2. Buat database dan tabel: impor `toko_api.sql` lewat phpMyAdmin (`http://localhost/phpmyadmin`) atau jalankan query SQL pembuatan tabel.
3. Tempatkan folder proyek di `D:\xampp\htdocs\toko-api` (atau sesuaikan dengan direktori web server Anda).
4. Akses melalui XAMPP di `http://localhost/toko-api/public`, atau jalankan:
   ```bash
   php spark serve --port 8080
   ```
   lalu buka `http://localhost:8080`.

Koneksi database telah dikonfigurasi pada file `app/Config/Database.php` (user `root`, tanpa password, database `toko_api`).

## Endpoint REST API

| Endpoint | Method | Body (JSON / Form-data) | Keterangan |
|---|---|---|---|
| `/registrasi` | POST | `nama`, `email`, `password` | Pendaftaran member baru |
| `/login` | POST | `email`, `password` | Login member & generate auth token |
| `/produk` | GET | — | Mendapatkan list seluruh produk |
| `/produk` | POST | `kode_produk`, `nama_produk`, `harga` | Menambah data produk baru |
| `/produk/{id}` | GET | — | Menampilkan detail produk berdasarkan ID |
| `/produk/{id}` | PUT / POST | `kode_produk`, `nama_produk`, `harga` | Mengubah data produk berdasarkan ID |
| `/produk/{id}/update` | POST | `kode_produk`, `nama_produk`, `harga` | Alternatif update produk untuk klien web/mobile |
| `/produk/{id}` | DELETE | — | Menghapus produk berdasarkan ID |

Format respons standar:
```json
{
  "code": 200,
  "status": true,
  "data": ...
}
```

## Struktur File Backend

| File | Isi & Fungsi |
|---|---|
| `app/Controllers/RestfulController.php` | Controller dasar turunan `ResourceController`, mengatur header CORS dan fungsi helper `responseHasil()` |
| `app/Controllers/RegistrasiController.php` | Menangani pendaftaran member dengan hashing password aman (`password_hash`) |
| `app/Controllers/LoginController.php` | Otentikasi member dan pembuatan auth token acak |
| `app/Controllers/ProdukController.php` | Menangani CRUD data produk (`list`, `create`, `detail`, `ubah`, `hapus`) |
| `app/Models/MRegistrasi.php`, `MMember.php` | Model untuk interaksi dengan tabel `member` |
| `app/Models/MLogin.php` | Model untuk token autentikasi pada tabel `member_token` |
| `app/Models/MProduk.php` | Model untuk interaksi dengan tabel `produk` |
| `app/Config/Routes.php` | Konfigurasi routing REST API `/registrasi`, `/login`, dan `/produk` |
| `toko_api.sql` | Skema database dan tabel SQL |
