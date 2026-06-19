# Sistem Rekomendasi Produk Berbasis Web Menggunakan Metode Scoring

[![Status Proyek](https://img.shields.io/badge/Status-Project%20Magang-blue)](#)
[![Teknologi Stack](https://img.shields.io/badge/Stack-PHP%20%7C%20MySQL%20%7C%20Bootstrap-orange)](#)

## 📌 Deskripsi Proyek
Proyek ini merupakan sebuah sistem pencarian dan rekomendasi produk berbasis web yang dikembangkan khusus untuk mengoptimalkan pengambilan keputusan pengguna berdasarkan preferensi kebutuhan (*user requirements*). Berbeda dengan sistem pencarian konvensional yang hanya mengandalkan pencocokan kata kunci (*string matching*), sistem ini menerapkan pengkondisian berbasis pembobotan nilai (scoring) untuk memberikan hasil rekomendasi yang presisi.

Aplikasi ini dirancang, diimplementasikan, dan didokumentasikan sebagai bagian dari luaran **Praktik Kerja Lapangan (Magang)** guna mengatasi permasalahan pemilihan perangkat/produk yang relevan bagi *end-user*.

---

## 🚀 Fitur Utama Sistem
- **Pencarian Berbasis Kebutuhan (*User Intent Analysis*):** Mengelompokkan kriteria rekomendasi berdasarkan intensitas aktivitas pengguna (contoh: Gaming, Editing, Kuliah, atau Kerja).
- **Multi-Filtering Dinamis:** Penyaringan data produk secara spesifik berdasarkan parameter Kategori, Rentang Harga (Budget), Brand/Merek, dan Spesifikasi Teknis.
- **Transparansi Nilai Skor:** Halaman detail yang memaparkan rincian perolehan poin dari setiap parameter kriteria secara transparan kepada pengguna.

---

## 🧮 Metodologi & Logika Perhitungan (Scoring System)
Sistem ini menggunakan pendekatan **Scoring Sederhana** (*Simple Weighting Scoring*) dengan mengevaluasi 3 kriteria utama dari input pengguna terhadap data spesifikasi produk yang tersedia di dalam database. Total skor maksimal yang dapat dicapai oleh sebuah produk adalah **100 Poin**.

### Bobot Parameter Penilaian:
1. **Kesesuaian Kategori Kebutuhan (`Bobot: 40%`):** Mengecek relevansi produk terhadap rumpun aktivitas pengguna. Jika produk memenuhi kriteria kebutuhan, akan mendapatkan **+40 Poin**.
2. **Kesesuaian Anggaran / Budget (`Bobot: 30%`):** Melakukan kalkulasi logis apakah harga produk berada di dalam rentang anggaran yang dialokasikan pengguna. Jika masuk kriteria, mendapatkan **+30 Poin**.
3. **Kesesuaian Spesifikasi Terarah (`Bobot: 30%`):** Mengevaluasi komponen teknis atau brand mutlak yang diinginkan pengguna. Jika memenuhi syarat, mendapatkan **+30 Poin**.

### Mekanisme Pengurutan (Sorting):
Setelah akumulasi nilai akhir (*Final Score*) dihitung, sistem menerapkan algoritma pengurutan data secara menurun (**Descending Order**). Produk dengan skor tertinggi secara otomatis akan menempati urutan teratas sebagai rekomendasi produk yang paling ideal bagi pengguna.

---

## 🛠️ Arsitektur & Teknologi Stack
Aplikasi ini dibangun menggunakan arsitektur web monolitik yang efisien untuk lingkungan lokal (*localhost*):
- **Back-End Development:** PHP Native (Pemrograman prosedural terstruktur dengan pemisahan komponen logika pengolahan data dan render tampilan).
- **Front-End Interface:** HTML5, CSS3, dan Bootstrap 5 Framework untuk menjamin antarmuka yang modern, bersih, serta responsif di berbagai perangkat.
- **Database Management System (DBMS):** MySQL sebagai media penyimpanan data relasional.
- **Environment Server:** XAMPP (Apache Control Panel & phpMyAdmin).

---

## 📂 Struktur Repositori
Berikut adalah visualisasi pohon direktori dari berkas sumber proyek ini:
```text
├── config/              # Direktori berisi file koneksi database core
├── assets/              # Berkas static (CSS framework, JS, dan komponen gambar)
├── index.php            # Halaman utama (Form Input kriteria & Filter Kebutuhan)
├── hasil.php            # File proses kalkulasi Scoring & Render Ranking Produk
├── detail.php           # Halaman visualisasi transparansi skor & detail produk
├── database_project.sql # Skema struktur dan data dummy database MySQL
└── README.md            # Dokumentasi utama sistem