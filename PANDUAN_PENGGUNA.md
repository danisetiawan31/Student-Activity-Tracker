# 📖 PANDUAN PENGGUNAAN - STUDENT ACTIVITY TRACKER

## 🚀 Memulai Aplikasi

### Persyaratan Sistem
- Flutter SDK 3.22 atau lebih baru
- Android Studio / VS Code
- Device/Emulator Android/iOS atau Windows

### Instalasi
1. Buka terminal di folder project
2. Jalankan perintah:
   ```bash
   flutter pub get
   ```
3. Jalankan aplikasi:
   ```bash
   flutter run
   ```

---

## 📱 Navigasi Aplikasi

### Bottom Navigation Bar
Aplikasi memiliki 3 tab utama:

1. **🏠 Home** - Halaman utama dengan daftar aktivitas
2. **➕ Add** - Shortcut untuk menambah aktivitas baru
3. **👤 Profile** - Profil pengembang dan statistik

---

## ✨ Fitur-Fitur Utama

### 1. Menambah Aktivitas Baru

**Cara 1: Menggunakan FAB (Floating Action Button)**
1. Di halaman Home, tekan tombol **"Tambah Aktivitas"** (tombol biru mengambang)
2. Akan muncul form input aktivitas

**Cara 2: Menggunakan Tab Add**
1. Tekan tab **"Add"** di bottom navigation
2. Otomatis membuka form input aktivitas

**Mengisi Form:**

1. **Nama Aktivitas** (Wajib)
   - Ketik nama aktivitas, contoh: "Belajar Pemrograman Flutter"
   - Tidak boleh kosong, akan muncul error jika dikosongkan

2. **Kategori Aktivitas** (Wajib)
   - Pilih dari dropdown:
     - 📚 Belajar
     - 🕌 Ibadah
     - ⚽ Olahraga
     - 🎬 Hiburan
     - ➕ Lainnya

3. **Durasi Aktivitas**
   - Geser slider untuk memilih durasi 1-8 jam
   - Durasi ditampilkan dalam format desimal (contoh: 2.5 jam)

4. **Status Aktivitas**
   - Toggle switch untuk menandai:
     - **ON** (hijau): Sudah Selesai ✓
     - **OFF** (orange): Belum Selesai

5. **Catatan Tambahan** (Optional)
   - Tambahkan catatan atau deskripsi detail
   - Bisa dikosongkan jika tidak perlu

6. **Simpan**
   - Tekan tombol **"Simpan Aktivitas"** (biru)
   - Muncul SnackBar konfirmasi hijau
   - Otomatis kembali ke halaman Home

7. **Batal**
   - Tekan tombol **"Batal"** untuk membatalkan
   - Tidak ada data yang tersimpan

---

### 2. Melihat Daftar Aktivitas

Di halaman **Home**, Anda akan melihat:

**Statistik Ringkasan (di atas)**
- 📊 **Total**: Jumlah semua aktivitas
- ✅ **Selesai**: Jumlah aktivitas yang sudah selesai
- ⏳ **Belum**: Jumlah aktivitas yang belum selesai

**Daftar Aktivitas (di bawah)**
Setiap kartu aktivitas menampilkan:
- 🎨 Icon kategori dengan warna berbeda
- 📝 Nama aktivitas
- 🏷️ Kategori
- ⏱️ Durasi (dalam jam)
- 🏷️ Badge status (Selesai/Belum)

**Jika belum ada aktivitas:**
- Muncul ilustrasi dan teks "Belum ada aktivitas"
- Petunjuk untuk tekan tombol + untuk menambahkan

---

### 3. Mencari Aktivitas (Bonus Feature)

**Cara Menggunakan Pencarian:**

1. Tekan icon **🔍 Search** di AppBar (kanan atas)
2. Ketik nama aktivitas atau kategori yang dicari
3. Hasil pencarian muncul secara real-time
4. Tekan salah satu hasil untuk melihat detailnya
5. Tekan **X** untuk menghapus pencarian
6. Tekan **←** untuk kembali

**Tips Pencarian:**
- Search case-insensitive (huruf besar/kecil sama)
- Bisa search berdasarkan nama atau kategori
- Hasil langsung muncul saat mengetik

---

### 4. Melihat Detail Aktivitas

**Cara Membuka Detail:**
1. Di halaman Home, tekan salah satu kartu aktivitas
2. Otomatis membuka halaman detail

**Informasi yang Ditampilkan:**

**Header:**
- Icon besar kategori dengan warna
- Nama aktivitas (judul besar)
- Badge status (Selesai/Belum)

**Informasi Detail:**
- 🏷️ **Kategori**: Jenis aktivitas
- ⏱️ **Durasi**: Lama waktu (dalam jam)
- 📅 **Tanggal Dibuat**: Kapan aktivitas ditambahkan
- ✅ **Status**: Selesai atau Belum Selesai

**Catatan:**
- Jika ada catatan, akan ditampilkan di card
- Jika tidak ada, muncul text "Tidak ada catatan"

**Tombol Aksi:**
- **← Kembali**: Kembali ke halaman Home
- **🗑️ Hapus**: Menghapus aktivitas (dengan konfirmasi)

---

### 5. Menghapus Aktivitas

**Cara 1: Dari Halaman Detail**
1. Buka detail aktivitas
2. Tekan tombol **"Hapus"** (merah)
3. Muncul dialog konfirmasi
4. Tekan **"Hapus"** untuk menghapus, atau **"Batal"** untuk membatalkan
5. Jika dihapus, muncul SnackBar merah dan kembali ke Home

**Cara 2: Dari AppBar Detail**
1. Di halaman detail, tekan icon **🗑️** di kanan atas
2. Muncul dialog konfirmasi yang sama
3. Pilih "Hapus" atau "Batal"

**Catatan Penting:**
- ⚠️ Data yang dihapus **TIDAK BISA** dikembalikan
- Selalu ada konfirmasi sebelum menghapus
- Pastikan Anda benar-benar ingin menghapus

---

### 6. Dark Mode Toggle (Bonus Feature)

**Cara Mengaktifkan Dark Mode:**

1. Tekan icon **🌓** di AppBar (kanan atas)
2. Mode akan berubah:
   - 🌞 **Light Mode**: Background putih, text hitam
   - 🌙 **Dark Mode**: Background hitam, text putih
3. Preferensi otomatis tersimpan
4. Saat buka aplikasi lagi, tema yang dipilih akan tetap aktif

**Keuntungan Dark Mode:**
- Lebih nyaman di mata saat malam hari
- Menghemat baterai (untuk layar OLED)
- Tampilan lebih modern

---

### 7. Profil & Statistik (Bonus Feature)

**Cara Membuka Profil:**
1. Tekan tab **"Profile"** di bottom navigation

**Yang Ditampilkan:**

**Profil Pengembang:**
- Avatar
- Nama pengembang
- NIM

**Statistik Aktivitas:**
- 📊 Total Aktivitas
- ✅ Aktivitas Selesai
- ⏱️ Total Jam Belajar (akumulasi semua durasi)

**Info Aplikasi:**
- Versi aplikasi
- About dialog dengan deskripsi

---

## 💾 Penyimpanan Data (SharedPreferences)

### Cara Kerja Otomatis:
1. **Auto Save**: Setiap kali menambah/hapus aktivitas, data otomatis tersimpan
2. **Auto Load**: Saat buka aplikasi, data otomatis dimuat
3. **Persistent**: Data tidak hilang meskipun aplikasi ditutup

### Data yang Disimpan:
- ✅ Semua aktivitas yang ditambahkan
- ✅ Preferensi Dark Mode
- ✅ Waktu pembuatan aktivitas

**Catatan:** Data disimpan di device lokal, tidak ada sinkronisasi cloud.

---

## 🎨 Kategori Aktivitas

### Belajar 📚 (Biru)
- Aktivitas akademik
- Membaca buku
- Mengerjakan tugas
- Belajar programming, dll

### Ibadah 🕌 (Hijau)
- Sholat
- Mengaji
- Kajian
- Kegiatan keagamaan

### Olahraga ⚽ (Orange)
- Jogging
- Gym
- Sepak bola
- Basket, dll

### Hiburan 🎬 (Ungu)
- Nonton film
- Main game
- Hangout
- Hobi, dll

### Lainnya ➕ (Abu-abu)
- Aktivitas lain yang tidak masuk kategori di atas

---

## 🎯 Tips & Trik

### Produktivitas:
1. **Catat Segera**: Tambahkan aktivitas setelah selesai agar tidak lupa
2. **Gunakan Kategori**: Pilih kategori yang tepat untuk analisis lebih baik
3. **Tambahkan Catatan**: Tulis detail penting di catatan
4. **Review Statistik**: Cek tab Profile untuk melihat progres

### Organisasi:
1. **Konsisten**: Catat aktivitas secara rutin
2. **Jujur**: Isi durasi yang akurat
3. **Update Status**: Tandai selesai setelah aktivitas sebenarnya selesai

### UI/UX:
1. **Dark Mode**: Gunakan saat malam hari
2. **Search**: Manfaatkan fitur search untuk aktivitas banyak
3. **Quick Add**: Gunakan tab Add untuk akses cepat

---

## ❓ FAQ (Frequently Asked Questions)

### Q: Data hilang setelah restart aplikasi?
**A:** Tidak, data tersimpan dengan SharedPreferences dan akan otomatis dimuat saat aplikasi dibuka kembali.

### Q: Bagaimana cara mengedit aktivitas?
**A:** Saat ini belum ada fitur edit. Alternatif: hapus aktivitas lama dan buat yang baru dengan data yang diperbarui.

### Q: Apakah bisa backup data?
**A:** Saat ini data tersimpan lokal di device. Tidak ada fitur export/import.

### Q: Maksimal berapa aktivitas yang bisa ditambahkan?
**A:** Tidak ada batasan, tapi performa tergantung device.

### Q: Durasi harus 1-8 jam?
**A:** Ya, sesuai spesifikasi tugas. Untuk aktivitas lebih lama, bisa dipecah jadi beberapa aktivitas.

### Q: Bisa ganti nama/NIM di Profile?
**A:** Saat ini harus edit manual di kode. Buka `home_page.dart` dan cari bagian Profile.

### Q: Dark mode tidak tersimpan?
**A:** Pastikan SharedPreferences berfungsi. Cek permission dan storage device.

---

## 🐛 Troubleshooting

### Aplikasi tidak jalan:
1. Pastikan Flutter SDK terinstall
2. Jalankan `flutter doctor` untuk cek setup
3. Jalankan `flutter pub get` untuk install dependencies

### Error saat compile:
1. Delete folder `build`
2. Jalankan `flutter clean`
3. Jalankan `flutter pub get`
4. Build ulang

### Data tidak tersimpan:
1. Cek permission storage device
2. Pastikan SharedPreferences terinstall
3. Cek console untuk error

### UI tidak rapi:
1. Restart aplikasi
2. Pastikan menggunakan Material 3
3. Cek screen size device

---

## 📞 Support

Jika mengalami masalah atau punya pertanyaan:
- Hubungi pengembang: [Email/Kontak]
- Baca dokumentasi di README.md
- Cek kode sumber untuk detail implementasi

---

## 🎓 Pembelajaran

Aplikasi ini dibuat untuk tugas Pemrograman Mobile dengan fokus pada:
- Flutter fundamentals
- State management
- Data persistence
- UI/UX design
- Navigation

---

**Selamat menggunakan Student Activity Tracker!** 🎉

*Semoga membantu meningkatkan produktivitas Anda!*

---

**Last Updated:** November 2024
**Version:** 1.0.0
