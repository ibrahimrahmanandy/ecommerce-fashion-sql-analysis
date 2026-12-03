# Analisis Performa Penjualan, Inventaris, dan Kepuasan Pelanggan E-Commerce Fashion

## 1. Ringkasan Proyek
Proyek ini menganalisis data operasional *e-commerce* fashion menggunakan SQL untuk menjawab kebutuhan tim manajemen, *buying*, gudang, serta *customer experience & product quality*. Seluruh *query* tersimpan rapi di [`queries/analysis_queries.sql`](queries/analysis_queries.sql).

## 2. Struktur Dataset
Dataset terdiri dari tabel relasional utama yang saling terhubung pada siklus transaksi:
- `orders`: Data pesanan pelanggan dan status pemrosesan (`order_id`, `customer_id`, `order_status`).
- `order_items`: Detail item terjual, jumlah unit (`quantity`), dan nilai transaksi (`subtotal_idr`).
- `products`: Katalog produk, kategori (`category`), nama produk (`name`), dan sisa stok (`stock`).
- `reviews`: Ulasan dan skor rating pelanggan (`review_id`, `order_id`, `product_id`, `rating`).

## 3. Data Cleaning & Standarisasi Kategori
Nama kategori pada `products` memiliki variasi penulisan (huruf besar/kecil dan istilah campur bahasa Indonesia/Inggris). Seluruh *query* kategori menstandarisasi nilai dengan `LOWER()` dan `CASE WHEN` ke label yang seragam:
- `Dress`
- `Kaos / T-shirt`
- `Jaket`
- `Aksesoris`
- `Celana`
- `Kemeja`

## 4. Ringkasan Analisis & Insight Bisnis

### Query 1: Performa Kategori Produk (`delivered`)
- **Tujuan:** Mengukur total unit terjual, nilai penjualan, dan rata-rata rating per kategori khusus pesanan berstatus `delivered`.
- **File Query:** Lihat bagian `1. PERFORMA KATEGORI PRODUK (DELIVERED)` di `queries/analysis_queries.sql`.
- **Visualisasi Hasil:** `![Hasil Query 1](images/query1_performa_kategori_delivered.png)`
- **Insight & Rekomendasi (Isi sesuai angka *Result Grid* kamu):**
  - Soroti kategori penyumbang pendapatan tertinggi dan kategori dengan rating paling stabil pada pesanan terkirim.
  - Bandingkan volume penjualan dengan rata-rata rating untuk memastikan produk laris tetap menjaga kepuasan pembeli.

### Query 2: Top 10 Produk Terlaris & Sisa Stok
- **Tujuan:** Menemukan 10 produk terlaris berdasarkan unit terjual dan total *revenue* dari pesanan valid (`order_status != 'cancelled'` dan `order_status != 'returned'`), lengkap dengan sisa stok saat ini.
- **File Query:** Lihat bagian `2. TOP 10 PRODUK TERLARIS & SISA STOK` di `queries/analysis_queries.sql`.
- **Visualisasi Hasil:** `![Hasil Query 2](images/query2_top10_produk_stok.png)`
- **Insight & Rekomendasi (Isi sesuai angka *Result Grid* kamu):**
  - Tandai produk terlaris dengan sisa stok tipis agar tim gudang dan *merchandising* bisa segera memprioritaskan *restock* sebelum terjadi *stockout*.
  - Bedakan antara produk dengan unit tinggi dan produk dengan kontribusi *revenue* besar.

### Query 3: Kategori dengan Rating Terendah
- **Tujuan:** Mengurutkan kategori dari rata-rata rating terendah (`ORDER BY rata_rata_rating ASC`) beserta jumlah ulasan (`COUNT(r.review_id)`) untuk mendeteksi potensi masalah kualitas produk.
- **File Query:** Lihat bagian `3. KATEGORI DENGAN RATING TERENDAH` di `queries/analysis_queries.sql`.
- **Visualisasi Hasil:** `![Hasil Query 3](images/query3_rating_terendah.png)`
- **Insight & Rekomendasi (Isi sesuai angka *Result Grid* kamu):**
  - Prioritaskan audit kualitas pada kategori dengan skor terendah yang juga memiliki jumlah ulasan signifikan (bukan sekadar sampel sangat kecil).
  - Koordinasikan dengan tim *product quality* untuk meninjau bahan, ukuran, atau kesesuaian deskripsi produk.

### Query 4: Penjualan Kategori untuk Perencanaan Restock
- **Tujuan:** Menghitung total unit terjual dan nilai penjualan per kategori dari seluruh pesanan non-`cancelled` dan non-`returned` sebagai dasar perencanaan *restock* tim *buying*.
- **File Query:** Lihat bagian `4. PENJUALAN KATEGORI UNTUK RESTOCK` di `queries/analysis_queries.sql`.
- **Visualisasi Hasil:** `![Hasil Query 4](images/query4_penjualan_restock.png)`
- **Insight & Rekomendasi (Isi sesuai angka *Result Grid* kamu):**
  - Gunakan urutan `banyak_terjual DESC` untuk menentukan alokasi anggaran pengadaan barang per kategori.
  - Bandingkan hasilnya dengan Query 1 agar terlihat selisih antara pesanan aktif/berjalan dan pesanan yang sudah berstatus `delivered`.

## 5. Cara Menjalankan
1. Buka MySQL Workbench dan hubungkan ke *database* proyek *e-commerce* fashion.
2. Buka file [`queries/analysis_queries.sql`](queries/analysis_queries.sql).
3. Jalankan setiap blok *query* sesuai kebutuhan analisis.
