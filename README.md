# Tugas Pertemuan 5 - Complete Registration Form (Flutter)

> Tugas Minggu ke-5: Membuat complete Android project menggunakan **Flutter** dengan implementasi semua materi yang dipelajari.

---

## Daftar Tugas

| No  | Fitur                                                   | Status |
| --- | ------------------------------------------------------- | ------ |
| 01  | Complete Form (Nama, Email, Password, Confirm Password) | ✅     |
| 02  | Advanced Validation (real-time validation)              | ✅     |
| 03  | Selection Controls (RadioGroup + Checkbox min 3)        | ✅     |
| 04  | Spinner & AlertDialog konfirmasi saat submit            | ✅     |
| 05  | Gesture Interaction (Long Press untuk reset form)       | ✅     |
| 06  | GitHub Repository dengan README                         | ✅     |

---

## Fitur Aplikasi

### 01 · Complete Form

- **Nama Lengkap** — TextFormField dengan validasi minimal 3 karakter
- **Email** — TextFormField dengan keyboard type email
- **Password** — TextFormField dengan toggle show/hide
- **Konfirmasi Password** — validasi kecocokan password

### 02 · Advanced Validation

- Validasi tidak boleh kosong (semua field)
- Format email (regex: `^[^@]+@[^@]+\.[^@]+$`)
- Password match antara password & konfirmasi
- **Real-time validation** — error muncul saat pengguna mengetik (`onChanged`)

### 03 · Selection Controls

- **RadioGroup** jenis kelamin — Laki-laki / Perempuan
- **Checkbox Hobi** — 10 pilihan hobi dengan animasi, minimal 3 harus dipilih
- Counter hobi yang dipilih dengan indikator warna

### 04 · Spinner & Dialog

- **DropdownButtonFormField** — pilih kota asal (data custom 10 kota)
- **AlertDialog konfirmasi** — muncul sebelum submit dengan ringkasan data
- Tombol Edit & Submit di dalam dialog

### 05 · Gesture Interaction

- **Long Press** pada tombol Reset → memunculkan dialog konfirmasi reset form
- **Tap biasa** → menampilkan hint snackbar

---

## Struktur Project

```
lib/
├── main.dart                   # Entry point & MaterialApp setup
├── models/
│   └── registration_model.dart # Data model registrasi
├── screens/
│   ├── registration_screen.dart # Main form screen
│   └── result_screen.dart       # Halaman hasil registrasi
├── utils/
│   └── validators.dart          # Semua fungsi validasi
└── widgets/
    ├── section_header.dart      # Widget header section bernomor
    └── hobby_checkbox.dart      # Widget checkbox hobi dengan animasi
```

---

## Tech Stack

- **Framework**: Flutter 3.x
- **Language**: Dart
- **State Management**: `setState` (local state)
- **UI**: Material Design 3

---

## Cara Menjalankan

### Prerequisites

- Flutter SDK `>=3.0.0` sudah terinstall
- Android Studio / VS Code dengan Flutter extension
- Device fisik atau emulator Android

### Steps

```bash
# 1. Clone repository
git clone https://github.com/Xyzting/tugas-pertemuan-5-mobile.git
cd week5-registration-flutter

# 2. Install dependencies
flutter pub get

# 3. Jalankan aplikasi
flutter run
```

### Build APK

```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

---

## Catatan Implementasi

### Real-time Validation

Validasi diimplementasikan menggunakan `onChanged` callback pada setiap `TextFormField`, sehingga error message langsung muncul saat pengguna mengetik tanpa perlu menekan tombol submit terlebih dahulu.

### Long Press Gesture

Menggunakan `GestureDetector` yang membungkus `OutlinedButton` untuk mendeteksi gesture long press, lalu menampilkan `AlertDialog` konfirmasi reset form.

### Spinner (Dropdown)

Menggunakan `DropdownButtonFormField<String>` dari Flutter Material yang terintegrasi langsung dengan `Form` dan `GlobalKey<FormState>` sehingga validasinya konsisten dengan field lainnya.

---
