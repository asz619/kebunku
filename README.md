# KebunKu

Aplikasi Android (Flutter) untuk bertani skala rumahan, khusus pemula. Bekerja **tanpa internet**, tanpa akun, tanpa iklan.

## Fitur

- **Panduan** (14 artikel): langkah pertama, lokasi & cahaya, wadah, media tanam, memilih benih & bibit, menyemai & pindah tanam, memilih & memakai pupuk, kompos rumahan, menyiram, hama & penyakit, musim hujan/kemarau, panen, hidroponik sederhana, kesalahan umum pemula.
- **Tanaman** (20 profil): sayur daun, sayur buah, bumbu & herbal. Tiap profil berisi cahaya, air, wadah, media, langkah menanam, pupuk, hama, tanda siap panen, dan tips.
- **Kebunku**: catat tanaman yang sedang ditanam. Aplikasi menghitung umur, fase, jadwal pindah tanam, jadwal pupuk susulan, dan perkiraan panen, plus jurnal (siram, pupuk, hama, panen + berat).
- **Cek Kendala** (31 masalah): penyakit jamur, bakteri, virus, hama, kekurangan/kelebihan hara, dan masalah perawatan. Dicari dari bagian tanaman yang bermasalah, jenis tanaman, atau kata gejala. Tiap kendala berisi gejala, penyebab, cara mengatasi, pencegahan, dan tanaman yang sering terkena. Data di `lib/data/kendala.dart`.
- **Beranda**: daftar "perlu dicek hari ini" dan tips harian.
- **Alat hitung**: kebutuhan media tanam per polybag/pot, takaran larutan pupuk dari label, dan jumlah tanaman per bedeng.
- **Disclaimer**: wajib dibaca saat aplikasi pertama dibuka, tampil di setiap panduan dan profil tanaman, dan lengkap di halaman Tentang. Isinya: panduan ini adalah salah satu metode, masih banyak metode lain yang dipakai orang dan mungkin berbeda.

## Struktur

```
lib/
  main.dart              titik awal, navigasi bawah 5 tab
  models.dart            Panduan, Blok isi, Tanaman, TanamanKu, Catatan
  data/panduan.dart      ISI SEMUA PANDUAN + teks disclaimer + tips harian
  data/tanaman.dart      PROFIL 20 TANAMAN (umur panen, jadwal pupuk, dll.)
  data/kendala.dart      31 PENYAKIT, HAMA & MASALAH (gejala, penyebab, cara mengatasi)
  jadwal.dart            hitungan umur, fase, agenda, tugas harian
  simpan.dart            penyimpanan lokal (shared_preferences)
  format.dart            format tanggal & angka Indonesia
  widgets.dart           kotak disclaimer, tampilan isi artikel
  layar/                 beranda, panduan, tanaman, kebun, alat, tentang
test/app_test.dart       tes logika jadwal + alur utama aplikasi
test/screenshot_test.dart  pembuat screenshot Play Store
tools/                   siapkan_android.py (dipakai CI), buat_ikon.py
web/play/                ikon 512, feature graphic, screenshot
web/kebunku/privasi.html kebijakan privasi (untuk dihosting)
```

## Mengubah isi

- Menambah/mengubah panduan: edit `lib/data/panduan.dart`. Isi artikel disusun dari `p()` (paragraf), `sub()` (subjudul), `poin([...])`, `langkah([...])`, `tips()`, dan `awas()`. Daftarkan artikel baru di `semuaKelompok`.
- Menambah tanaman: tambahkan `Tanaman(...)` di `lib/data/tanaman.dart`. **Jangan mengganti `id` tanaman yang sudah ada**, karena catatan pengguna menyimpan id tersebut.
- Tes `semua profil tanaman masuk akal` memeriksa id ganda dan jadwal yang tidak logis.

## Build APK (tanpa Android Studio)

1. Push folder ini ke GitHub (branch `main`).
2. Tab **Actions** → **Build Android**. Workflow menjalankan pemeriksaan kode dan tes dulu, lalu membangun APK.
3. Unduh artifact **kebunku-apk** untuk dicoba di HP. Setelah kunci upload dipasang, muncul juga **kebunku-aab-playstore** untuk Play Console.

Nomor build naik otomatis mengikuti nomor run workflow.

## Kunci rilis (GitHub Secrets)

1. Isi secret `KEYSTORE_PASSWORD` (minimal 6 karakter) dan `KEY_ALIAS` (`upload`).
2. Tab **Actions** → **Buat kunci upload (sekali saja)** → **Run workflow**.
3. Unduh artifact **kunci-upload-RAHASIA** (hanya tersedia 1 hari). Isi `KEYSTORE_BASE64.txt` ditempel ke secret baru `KEYSTORE_BASE64`.
4. Simpan `upload-keystore.jks` dan kata sandinya di tempat aman, jangan dimasukkan ke folder project.

## Screenshot Play Store

Workflow **Screenshot Play Store** merender 8 layar (1080×1920) dengan data contoh dan meng-commit hasilnya ke `web/play/screenshot/`. Jalan otomatis saat `lib/` berubah. Ringkasan hasil ada di `LAPORAN.txt`.

## Sebelum rilis

- Application ID: `id.kebunku.app` (di `tools/siapkan_android.py`). Tidak bisa diganti setelah upload pertama.
- Kebijakan privasi sudah online di Google Sites (akun zho4213): https://sites.google.com/view/kebunku-kebijakanprivasi — cantumkan alamat ini di Play Console. Bila isi `KEBIJAKAN_PRIVASI.md` berubah, ubah juga situs tersebut.
- Teks listing Play Store ada di `web/play/LISTING.md`.
- Ikon & feature graphic dibuat ulang dengan `python tools/buat_ikon.py`.
