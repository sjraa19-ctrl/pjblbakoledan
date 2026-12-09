BAKOL EDAN — WEBSITE PJBL TEFA
================================
TEKNOLOGI: PHP Native, MySQL, PDO, HTML, CSS, JavaScript. Jalankan memakai XAMPP.

FOTO PRODUK
- original-asin.jpg: foto kemasan original cokelat yang diunggah.
- original-manis.jpg: salinan foto original yang sama persis sesuai instruksi.
- matcha.jpg: foto kemasan hijau.
- vanilla.jpg: foto kemasan putih.
- tiramissu.jpg: foto paling kanan yang diunggah.
- cokelat.jpg: placeholder lokal berlabel; foto cokelat khusus belum tersedia sebagai file terpisah.
Foto asli yang tersedia disimpan lokal di assets/images. Ganti cokelat.jpg jika foto khusus cokelat sudah diberikan.

INSTALASI
1. Ekstrak folder bakol-edan ke C:\xampp\htdocs\
2. Buka XAMPP, Start Apache dan MySQL.
3. Buka http://localhost/phpmyadmin
4. Pilih Import, unggah database/bakol_edan.sql, lalu Go.
5. Pastikan config/database.php memakai host 127.0.0.1, user root, password kosong (default XAMPP).
6. Buka http://localhost/bakol-edan/setup-admin.php sekali untuk membuat akun admin.
7. Setelah berhasil, hapus setup-admin.php.
8. Pembeli: http://localhost/bakol-edan/
9. Admin: http://localhost/bakol-edan/admin/login.php

LOGIN DEMO
Email: admin@bakoledan.com
Username: admin
Password: Admin123!

FITUR
- Katalog 6 produk; semua harga awal Rp15.000.
- Original Asin dan Original Manis memakai foto original yang sama.
- Dua produk READY, empat SOLD OUT.
- Keranjang, checkout COD/transfer, stok dikurangi dengan transaksi DB.
- Lacak pesanan menggunakan kode dan nomor WhatsApp.
- Admin: dashboard, CRUD produk, ubah status pesanan, pembayaran, laporan tanggal, pengaturan toko.
- PWA manifest + service worker dasar.

CATATAN PENGUJIAN
Project ini disusun untuk dijalankan pada XAMPP. Lingkungan pembuatan tidak menjalankan server Apache/MySQL, jadi lakukan uji runtime di komputer setelah impor database. Ganti password admin setelah login pertama. Konfigurasi HTTPS diperlukan untuk instalasi PWA di luar localhost.
