# Praktikum Pemrograman Mobile — Flutter (`H1D024098`)

Repository ini berisi hasil praktikum mata kuliah **Pemrograman Mobile** menggunakan framework **Flutter** dan backend **CodeIgniter 4 RESTful API** dalam satu proyek berkelanjutan (`flutter_mobile1`).

---

## Identitas Mahasiswa

| Keterangan | Data |
| :--- | :--- |
| **Nama** | Talitha Maharani Nashier |
| **NIM** | `H1D024098` |
| **Shift KRS** | H |
| **Shift Sekarang** | D |
| **Mata Kuliah** | Praktikum Pemrograman Mobile |
| **GitHub** | [talithanashier](https://github.com/talithanashier) |

---

## Daftar Modul

| Modul | Judul |
| :--- | :--- |
| [Modul 2](#modul-2--pengenalan-dan-desain-framework-flutter) | Pengenalan dan Desain Framework Flutter |
| [Modul 3](#modul-3--routes-side-menu-login-dan-local-storage) | Routes, Side Menu, Login dan Local Storage |
| [Modul 4](#modul-4--operasi-crud-dengan-restful-api-codeigniter-4-bagian-1) | Operasi CRUD dengan RESTful API CodeIgniter 4 (Bagian 1) |
| [Modul 5](#modul-5--crud-flutter-bagian-2-menyambungkan-ke-rest-api) | CRUD Flutter Bagian 2: Menyambungkan ke REST API |

---

## Modul 2 — Pengenalan dan Desain Framework Flutter

Pada Modul 2 dipelajari pembuatan tampilan dasar menggunakan `StatelessWidget` dan `StatefulWidget`, tata letak `Column` dan `Row`, form input (`TextField`), pengiriman data antar halaman menggunakan `Navigator.push` + `MaterialPageRoute`, serta menampilkan daftar data menggunakan `ListView` dan `Card`.

### 1. Widget Dasar (`HelloWorld`, `ColumnWidget`, `RowWidget`)

- **Hello World** (`lib/hello_world.dart`): Menampilkan teks `"Hello World"` di tengah layar menggunakan `Scaffold`, `AppBar`, dan `Center`.
- **Column Widget** (`lib/column_widget.dart`): Mengatur tata letak child widget secara vertikal.
- **Row Widget** (`lib/row_widget.dart`): Mengatur tata letak child widget secara horizontal.
- **Menu Utama** (`lib/menu_utama.dart`): Halaman launcher untuk membuka masing-masing latihan widget Modul 2.

| Hello World | Column Widget | Row Widget |
| :---: | :---: | :---: |
| ![Hello World](screenshots/modul2/hello-world.png) | ![Column Widget](screenshots/modul2/column.png) | ![Row Widget](screenshots/modul2/row.png) |

### 2. Form Produk, Detail Produk & List Data Produk

- **Form Produk** (`lib/ui/produk_form.dart`): Form input `Kode Produk`, `Nama Produk`, dan `Harga` yang mengirimkan data ke halaman detail saat tombol **Simpan** ditekan.
- **Detail Produk** (`lib/ui/produk_detail.dart`): Menampilkan detail informasi produk (`Kode Produk`, `Nama Produk`, dan `Harga Produk`) yang diterima melalui constructor.
- **List Data Produk** (`lib/ui/produk_page.dart`): Menampilkan daftar produk dalam `ListView` dengan `Card` dan `ListTile`, tombol `+` di `AppBar` menuju `ProdukForm`, serta aksi klik item menuju `ProdukDetail`.

| Form Produk | Detail Produk | List Data Produk |
| :---: | :---: | :---: |
| ![Form Produk](screenshots/modul2/form.png) | ![Detail Produk](screenshots/modul2/detail.png) | ![List Data Produk](screenshots/modul2/list.png) |

---

## Modul 3 — Routes, Side Menu, Login dan Local Storage

Pada Modul 3 ditambahkan sistem autentikasi login lokal, penyimpanan data pengguna di local storage menggunakan package `shared_preferences`, navigasi multi-halaman, serta menu samping (`Drawer`) di `lib/sidemenu.dart`.

- **Login Page** (`lib/login_page.dart`): Input `username` dan `password` (`admin`/`admin`), menampilkan `AlertDialog`, serta menyimpan username ke `SharedPreferences`.
- **Home Page** (`lib/home_page.dart`): Membaca kembali `username` dari `SharedPreferences` pada `initState()` dan menampilkannya pada layar utama.
- **Side Menu** (`lib/sidemenu.dart`): `Drawer` berisi navigasi ke **Home** dan **About**.
- **About Page** (`lib/about_page.dart`): Halaman informasi aplikasi yang dilengkapi side menu.

```text
LoginPage ──(admin / admin)──► Dialog "Login Berhasil" ──► HomePage (Baca SharedPreferences)
   │                                                             │
   └──(Kredensial Salah)──► Dialog "Login Gagal"                 ├── Drawer ──► AboutPage
                                                                 └── Drawer ──► Logout (Hapus Prefs) ──► LoginPage
```

| Login | Login Gagal | Login Berhasil |
| :---: | :---: | :---: |
| ![Login](screenshots/modul3/login.png) | ![Login Gagal](screenshots/modul3/login-gagal.png) | ![Login Berhasil](screenshots/modul3/login-berhasil.png) |

| Home Page | Side Menu | About Page |
| :---: | :---: | :---: |
| ![Home Page](screenshots/modul3/home.png) | ![Side Menu](screenshots/modul3/sidemenu.png) | ![About Page](screenshots/modul3/about.png) |

---

## Modul 4 — Operasi CRUD dengan RESTful API CodeIgniter 4 (Bagian 1)

Pada Modul 4 Bagian 1 dibangun backend RESTful API menggunakan **CodeIgniter 4** dan database **MySQL** (`toko-api`), serta pembuatan model dan antarmuka aplikasi **Toko Kita** di Flutter (`Registrasi`, `Login`, `List Produk`, `Tambah Produk`, `Detail Produk`, dan `Ubah Produk`).

### 1. Backend RESTful API (`backend/toko-api`)

- **Database (`toko_api`)**: Terdiri dari tabel `member` (`id`, `nama`, `email`, `password`), `member_token` (`id`, `member_id`, `auth_key`), dan `produk` (`id`, `kode_produk`, `nama_produk`, `harga`).
- **Controller**: `RestfulController` (base JSON response), `RegistrasiController`, `LoginController`, dan `ProdukController`.
- **Data Awal Produk**:
  1. `A001` — **Kamera** (`5000000`)
  2. `A002` — **Kulkas** (`2500000`)
  3. `A003` — **Mesin Cuci** (`2000000`)

| Endpoint | Method | Parameter / Body | Fungsi |
| :--- | :---: | :--- | :--- |
| `/registrasi` | `POST` | `nama`, `email`, `password` | Mendaftarkan member baru dengan `password_hash` |
| `/login` | `POST` | `email`, `password` | Verifikasi akun & generate auth token di `member_token` |
| `/produk` | `GET` | — | Mengambil seluruh daftar produk |
| `/produk` | `POST` | `kode_produk`, `nama_produk`, `harga` | Menambahkan produk baru |
| `/produk/{id}` | `GET` | — | Menampilkan detail satu produk berdasarkan ID |
| `/produk/{id}` | `PUT` / `POST` | `kode_produk`, `nama_produk`, `harga` | Mengubah data produk berdasarkan ID |
| `/produk/{id}/update` | `POST` | `kode_produk`, `nama_produk`, `harga` | Endpoint update data produk |
| `/produk/{id}` | `DELETE` | — | Menghapus produk berdasarkan ID |

Format respons standar dari `RestfulController::responseHasil()`:
```json
{
  "code": 200,
  "status": true,
  "data": ...
}
```

### 2. Pondasi Model & Antarmuka Flutter

- **Model (`lib/model/`)**:
  - `login.dart`: Mapping respons login (`code`, `status`, `token`, `userID`, `userEmail`).
  - `registrasi.dart`: Mapping respons registrasi (`code`, `status`, `data`).
  - `produk.dart`: Mapping data produk (`id`, `kodeProduk`, `namaProduk`, `hargaProduk`).
- **User Interface (`lib/ui/`)**:
  - `registrasi_page.dart`: Form registrasi (Nama min. 3 karakter, validasi email, Password min. 6 karakter, Konfirmasi Password).
  - `login_page.dart`: Form login dengan tombol navigasi ke halaman Registrasi.
  - `produk_page.dart`: Daftar produk (`ListView`) dengan tombol `+` di `AppBar` dan drawer menu **Logout**.
  - `produk_form.dart`: Satu form dinamis untuk mode **Tambah Produk** dan **UBAH PRODUK**.
  - `produk_detail.dart`: Tampilan detail produk dengan tombol **EDIT** dan **DELETE** beserta dialog konfirmasi hapus.

### 3. Dokumentasi Screenshot Modul 4

| Login | Registrasi | Side Menu (Logout) |
| :---: | :---: | :---: |
| ![Login](screenshots/modul4/login.png) | ![Registrasi](screenshots/modul4/registrasi.png) | ![Side Menu](screenshots/modul4/sidemenu.png) |

| List Produk | Tambah Produk | Detail Produk |
| :---: | :---: | :---: |
| ![List Produk](screenshots/modul4/list.png) | ![Tambah Produk](screenshots/modul4/form-tambah.png) | ![Detail Produk](screenshots/modul4/detail.png) |

| Ubah Produk | Dialog Sukses Ubah | Dialog Konfirmasi Hapus |
| :---: | :---: | :---: |
| ![Ubah Produk](screenshots/modul4/form-ubah.png) | ![Sukses Ubah](screenshots/modul4/ubah-sukses.png) | ![Konfirmasi Hapus](screenshots/modul4/hapus.png) |

---

## Modul 5 — CRUD Flutter Bagian 2: Menyambungkan ke REST API

Pada Modul 5 seluruh tampilan aplikasi **Toko Kita** dihubungkan secara penuh ke REST API `toko-api` (CodeIgniter 4 & MySQL) menggunakan arsitektur **BLoC**, penyimpanan token & sesi lokal via **`SharedPreferences`**, error handling terstruktur (`AppException`), serta dialog feedback (`SuccessDialog` & `WarningDialog`).

### 1. Komponen Teknis Modul 5

1. **Dependensi (`pubspec.yaml`)**:
   - `http: ^1.6.0`: Komunikasi data HTTP (`GET`, `POST`, `PUT`, `DELETE`) dengan header JSON dan Bearer token.
   - `shared_preferences: ^2.5.6`: Penyimpanan sesi pengguna (`token` dan `userID`) secara lokal.
2. **Helpers (`lib/helpers/`)**:
   - `user_info.dart`: Mengelola token dan sesi user (`setToken`, `getToken`, `setUserID`, `getUserID`, `logout`).
   - `app_exception.dart`: Custom exception handler (`FetchDataException`, `BadRequestException`, `UnauthorisedException`, `UnprocessableEntityException`, `InvalidInputException`).
   - `api.dart`: HTTP Client wrapper untuk `GET`, `POST`, `PUT`, dan `DELETE` beserta otorisasi `Bearer <token>`.
   - `api_url.dart`: Manajemen endpoint API dengan deteksi platform otomatis (`localhost` untuk Web/Desktop, `10.0.2.2` untuk Android Emulator).
3. **BLoC Layer (`lib/bloc/`)**:
   - `registrasi_bloc.dart`: Menghubungkan proses pendaftaran akun ke `POST /registrasi`.
   - `login_bloc.dart`: Menghubungkan proses autentikasi ke `POST /login`.
   - `logout_bloc.dart`: Menghapus sesi lokal saat pengguna memilih **Logout**.
   - `produk_bloc.dart`: Operasi CRUD produk (`getProduks`, `addProduk`, `updateProduk`, `deleteProduk`).
4. **Dialog Feedback (`lib/widget/`)**:
   - `success_dialog.dart`: Pop-up notifikasi **SUKSES** saat registrasi, simpan, atau ubah data berhasil.
   - `warning_dialog.dart`: Pop-up notifikasi **GAGAL** saat terjadi kesalahan validasi maupun koneksi server.
5. **Integrasi & Session Checker (`lib/main.dart`, `lib/ui/`)**:
   - `main.dart`: Mengecek token via `UserInfo().getToken()` di `initState()` — langsung membuka `ProdukPage` jika token tersimpan, atau `LoginPage` jika belum login.
   - `registrasi_page.dart` & `login_page.dart`: Menjalankan `RegistrasiBloc` dan `LoginBloc`, menyimpan `token` & `userID` ke `SharedPreferences`, serta menampilkan loading indicator selama request berjalan.
   - `produk_page.dart`: Memuat daftar produk real-time dari server menggunakan `FutureBuilder<List<Produk>>` dan `ProdukBloc.getProduks()`.
   - `produk_form.dart` & `produk_detail.dart`: Menyimpan produk baru (`addProduk`), mengubah data (`updateProduk`), dan menghapus data (`deleteProduk`) langsung ke database MySQL.

### 2. Alur Fitur & Dokumentasi Screenshot Modul 5

#### A. Registrasi & Login Akun
Pengguna mendaftarkan akun baru (`talitha@gmail.com`) hingga muncul dialog **SUKSES**, lalu masuk melalui halaman Login (menampilkan loading spinner saat autentikasi berlangsung) untuk masuk ke `List Produk`.

| Registrasi Sukses | Proses Login | List Produk Awal |
| :---: | :---: | :---: |
| ![Registrasi Sukses](screenshots/modul5/registrasi-sukses.png) | ![Login](screenshots/modul5/login.png) | ![List Produk Awal](screenshots/modul5/list-awal.png) |

#### B. Create Data (`Tambah Produk`)
Menekan tombol **`+`** di AppBar membuka form `Tambah Produk`. Memasukkan data baru (`A004`, `Smart TV`, `75000000`) dan menekan **Simpan** mengirim request `POST /produk`, menampilkan dialog **SUKSES** *"Data berhasil disimpan"*, dan memperbarui `List Produk`.

| Form Tambah Produk | Dialog Simpan Sukses | List Produk Setelah Tambah |
| :---: | :---: | :---: |
| ![Tambah Produk](screenshots/modul5/tambah.png) | ![Tambah Sukses](screenshots/modul5/tambah-sukses.png) | ![List Setelah Tambah](screenshots/modul5/list-tambah.png) |

#### C. Update Data (`Ubah Produk`)
Membuka detail produk `Kamera` lalu menekan **EDIT** akan menampilkan form `UBAH PRODUK`. Mengubah harga menjadi `55000000` dan menekan **UBAH** menyimpan perubahan ke server, menampilkan dialog *"Data berhasil diubah"*, dan langsung memperbarui nilai harga pada `List Produk`.

| Form Ubah Produk | Dialog Ubah Sukses | List Produk Setelah Ubah |
| :---: | :---: | :---: |
| ![Ubah Produk](screenshots/modul5/ubah.png) | ![Ubah Sukses](screenshots/modul5/ubah-sukses.png) | ![List Setelah Ubah](screenshots/modul5/list-ubah.png) |

#### D. Delete Data (`Hapus Produk`)
Pada halaman `Detail Produk` (`A004` Smart TV), menekan **DELETE** memunculkan konfirmasi *"Yakin ingin menghapus data ini?"*. Menekan **Ya** menjalankan `ProdukBloc.deleteProduk()` (`DELETE /produk/{id}`) dan produk langsung terhapus dari `List Produk`.

| Dialog Konfirmasi Hapus | List Produk Setelah Hapus |
| :---: | :---: |
| ![Konfirmasi Hapus](screenshots/modul5/hapus.png) | ![List Setelah Hapus](screenshots/modul5/list-hapus.png) |

---

## Struktur Folder Proyek

```text
flutter_mobile1/
├── lib/
│   ├── bloc/
│   │   ├── login_bloc.dart          Request autentikasi login ke API
│   │   ├── logout_bloc.dart         Penghapusan sesi & token lokal
│   │   ├── produk_bloc.dart         Operasi CRUD produk ke API
│   │   └── registrasi_bloc.dart     Request pendaftaran member baru
│   ├── helpers/
│   │   ├── api.dart                 HTTP Client (GET, POST, PUT, DELETE)
│   │   ├── api_url.dart             Daftar endpoint & deteksi host otomatis
│   │   ├── app_exception.dart       Penanganan exception HTTP & koneksi
│   │   └── user_info.dart           Penyimpanan token & userID (SharedPreferences)
│   ├── model/
│   │   ├── login.dart               Model data Login
│   │   ├── produk.dart              Model data Produk
│   │   └── registrasi.dart          Model data Registrasi
│   ├── ui/
│   │   ├── login_page.dart          Halaman Login Toko Kita
│   │   ├── produk_detail.dart       Halaman Detail Produk
│   │   ├── produk_form.dart         Form Tambah & Ubah Produk
│   │   ├── produk_page.dart         Halaman List Produk
│   │   └── registrasi_page.dart     Halaman Registrasi Toko Kita
│   ├── widget/
│   │   ├── success_dialog.dart      Dialog notifikasi SUKSES
│   │   └── warning_dialog.dart      Dialog notifikasi GAGAL
│   ├── about_page.dart              Halaman About (Modul 3)
│   ├── column_widget.dart           Latihan Column (Modul 2)
│   ├── hello_world.dart             Latihan Hello World (Modul 2)
│   ├── home_page.dart               Halaman Home (Modul 3)
│   ├── login_page.dart              Halaman Login lokal (Modul 3)
│   ├── main.dart                    Entry point MyApp "Toko Kita" & cek sesi
│   ├── menu_utama.dart              Launcher latihan widget (Modul 2)
│   ├── row_widget.dart              Latihan Row (Modul 2)
│   └── sidemenu.dart                Drawer navigasi (Modul 3)
├── backend/
│   └── toko-api/                    REST API CodeIgniter 4 + MySQL + toko_api.sql
├── screenshots/
│   ├── modul2/                      Screenshot hasil Modul 2
│   ├── modul3/                      Screenshot hasil Modul 3
│   ├── modul4/                      Screenshot hasil Modul 4
│   └── modul5/                      Screenshot hasil Modul 5
├── test/
│   └── widget_test.dart             Pengujian widget & model Toko Kita
└── pubspec.yaml
```

---

## Cara Menjalankan Aplikasi

1. **Jalankan Server Backend (`toko-api`)**:
   - Pastikan **Apache** dan **MySQL** berjalan melalui XAMPP Control Panel.
   - Buat database `toko_api` dan impor file `backend/toko-api/toko_api.sql` melalui phpMyAdmin (`http://localhost/phpmyadmin`).
   - Pastikan folder `toko-api` berada di `htdocs/toko-api` sehingga dapat diakses pada `http://localhost/toko-api/public`, atau jalankan `php spark serve --port 8080`.
2. **Pasang Dependensi Flutter**:
   ```bash
   flutter pub get
   ```
3. **Jalankan Aplikasi**:
   - Melalui browser Chrome:
     ```bash
     flutter run -d chrome
     ```
   - Melalui Android Emulator / perangkat fisik:
     ```bash
     flutter run
     ```

## Pengujian & Verifikasi

- `flutter test`: **6 dari 6 test lulus** (`MyApp` session check, validasi `LoginPage` & `RegistrasiPage`, mode Tambah/Ubah `ProdukForm`, `ProdukDetail` + dialog hapus, serta parsing JSON model `Produk` & `Login`).
- `flutter analyze --no-fatal-infos`: **0 error & 0 warning**.
- Pengujian fungsional end-to-end: Alur Registrasi, Login, Tampil List Produk, Tambah Produk, Ubah Produk, Hapus Produk, dan Logout telah diuji langsung terhubung dengan server CodeIgniter 4 dan database MySQL.
