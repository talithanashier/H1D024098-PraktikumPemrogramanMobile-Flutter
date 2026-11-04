Praktikum Pemrograman Mobile, Modul 2: Pengenalan dan Desain Framework Flutter.

- Nama: Talitha Maharani Nashier
- NIM: H1D024098
- Shift Lama: H
- Shift Baru; D

## Tentang Proyek

Repositori ini berisi hasil latihan Modul 2, yaitu membuat aplikasi Flutter pertama dan mencoba widget-widget dasar: teks sederhana, susunan `Column` dan `Row`, form input, dan daftar produk dengan `ListView`. Bahasa yang dipakai adalah Dart.

Semua latihan digabung dalam satu aplikasi lewat halaman **Menu Utama**. Dari menu itu, tiap latihan dibuka dengan sekali ketuk dan bisa kembali lewat tombol back di AppBar.

## Platform

Proyek ini dibuat dengan Flutter sehingga satu codebase Dart bisa dijalankan di banyak platform. Folder platform yang ada di proyek ini:

| Platform | Folder |
|---|---|
| Android | `android/` |
| iOS | `ios/` |
| Web | `web/` |
| Windows | `windows/` |
| macOS | `macos/` |
| Linux | `linux/` |

## Daftar Latihan

1. **Hello World** (`lib/hello_world.dart`): halaman dengan `AppBar` dan teks "Hello World" di tengah layar.
2. **Memecah file** (`lib/main.dart`): `MyApp` dipisah dari halaman yang ditampilkan, lalu halaman dipanggil lewat `import` dan properti `home`.
3. **Column** (`lib/column_widget.dart`): empat teks (Kolom 1 sampai 4) tersusun vertikal dan rata kiri.
4. **Row** (`lib/row_widget.dart`): empat teks (Row 1 sampai 4) tersusun horizontal.
5. **Form produk** (`lib/ui/produk_form.dart`): input kode, nama, dan harga produk, ditambah tombol Simpan.
6. **Detail produk** (`lib/ui/produk_detail.dart`): halaman yang menampilkan data hasil isian form.
7. **List produk** (`lib/ui/produk_page.dart`): `ListView` berisi tiga `Card` produk (Kulkas, Playstation, Radio).
8. **Menu utama** (`lib/menu_utama.dart`): tambahan di luar modul. Halaman berisi daftar menu untuk membuka semua latihan di atas, dan menjadi `home` di `main.dart`.

## Konsep yang Dipelajari

**Jenis widget**

- `StatelessWidget` untuk tampilan yang tetap, seperti `HelloWorld`, `ColumnWidget`, `RowWidget`, `ProdukDetail`, dan `MenuUtama`.
- `StatefulWidget` untuk tampilan yang bisa berubah atau menyimpan data, seperti `ProdukForm` dan `ProdukPage`. Strukturnya terdiri dari dua class: widget itu sendiri dan class `State` yang memegang data serta method `build()`.

**Susunan widget**

Aplikasi dibangun sebagai pohon widget: `MaterialApp` membungkus `Scaffold`, lalu `Scaffold` berisi `AppBar` dan `body`. Widget dengan satu anak memakai parameter `child` (contoh: `Center`, `Card`), sedangkan widget dengan banyak anak memakai `children` (contoh: `Column`, `Row`, `ListView`).

**Mengambil input dan pindah halaman**

- `TextEditingController` dipasang di setiap `TextField` supaya teks yang diketik bisa dibaca lewat `.text`.
- Saat tombol Simpan ditekan, `Navigator.of(context).push(MaterialPageRoute(...))` membuka `ProdukDetail` dan mengirim data form lewat constructor.
- `ProdukDetail` memakai parameter `required`, jadi data wajib dikirim, lalu ditampilkan dengan string interpolation seperti `$namaProduk`.
- Di `MenuUtama`, pola `Navigator.push` yang sama dipakai lewat satu method `_menu()` yang dipanggil berulang untuk tiap halaman.

**Tema**

`main.dart` memakai Material 3 (`useMaterial3: true`) dengan warna dasar biru. `AppBarTheme` diatur supaya AppBar berwarna biru dengan teks putih, mirip tampilan di modul.

## Struktur Folder

```
flutter_mobile1/
├── lib/                      kode aplikasi (ditulis sendiri)
│   ├── main.dart
│   ├── menu_utama.dart
│   ├── hello_world.dart
│   ├── column_widget.dart
│   ├── row_widget.dart
│   └── ui/
│       ├── produk_form.dart
│       ├── produk_detail.dart
│       └── produk_page.dart
├── test/
│   └── widget_test.dart
├── android/                  platform Android
├── ios/                      platform iOS
├── web/                      platform Web
├── windows/                  platform Windows
├── macos/                    platform macOS
├── linux/                    platform Linux
├── pubspec.yaml              daftar dependensi dan konfigurasi proyek
├── pubspec.lock
└── analysis_options.yaml
```

Folder platform (`android/`, `ios/`, `web/`, `windows/`, `macos/`, `linux/`) dibuat otomatis oleh Flutter, sedangkan kode yang ditulis sendiri ada di `lib/`.

## Menjalankan Aplikasi

```bash
flutter pub get
flutter run
```

Pilih perangkat yang tersedia saat diminta. Bisa juga langsung menentukan targetnya, misalnya:

```bash
flutter run -d chrome     # Web
flutter run -d windows    # Windows
flutter run -d android    # Android (HP atau emulator)
```
## Tampilan Aplikasi

### Menu Utama
<img width="776" height="1597" alt="image" src="https://github.com/user-attachments/assets/83018ac4-56e9-43f1-85df-2ecd861995e3" />

### Hello World
<img width="776" height="1597" alt="image" src="https://github.com/user-attachments/assets/76c01a48-891a-4364-999d-fed32d419e89" />

### Column dan Row
<img width="776" height="1597" alt="image" src="https://github.com/user-attachments/assets/e60b3ca5-45e3-4f0f-8813-dd2f9eb53cb1" />
<img width="776" height="1597" alt="image" src="https://github.com/user-attachments/assets/4ac86ada-0112-4c3c-b06c-4c0c1fb580c2" />


### Form dan Detail Produk
<img width="776" height="1597" alt="image" src="https://github.com/user-attachments/assets/0af3e947-fc28-49e3-a132-4bf4014797ad" />
<img width="776" height="1597" alt="image" src="https://github.com/user-attachments/assets/91f2992f-5e58-4b32-bf20-d5f2436bac3f" />

### List Produk
<img width="776" height="1597" alt="image" src="https://github.com/user-attachments/assets/7f520ed4-b40f-4089-81fd-beaa1e3defb0" />
