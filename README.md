# Analisis Performa Penjualan, Inventaris, dan Kepuasan Pelanggan E-Commerce Fashion

## 1. Ringkasan Proyek
Proyek ini menganalisis data operasional *e-commerce* fashion menggunakan SQL untuk menjawab kebutuhan tim manajemen, *buying*, gudang, serta *customer experience & product quality*. Seluruh *query* tersimpan rapi di [`queries/analysis_queries.sql`](queries/analysis_queries.sql).

## 2. Struktur Dataset
Dataset latihan *e-commerce* fashion ini berasal dari platform latihan data **[Ngulik Data](https://ngulikdata.com/)** dan terdiri dari tabel relasional utama yang saling terhubung pada siklus transaksi:
- `orders`: Data pesanan pelanggan dan status pemrosesan (`order_id`, `customer_id`, `order_status`).
- `order_items`: Detail item terjual, jumlah unit (`quantity`), dan nilai transaksi (`subtotal_idr`).
- `products`: Katalog produk, kategori (`category`), nama produk (`name`), dan sisa stok (`stock`).
- `reviews`: Ulasan dan skor rating pelanggan (`review_id`, `order_id`, `product_id`, `rating`).

*(Catatan: kolom yang dicantumkan di atas adalah atribut utama yang digunakan dalam analisis; setiap tabel dapat memiliki kolom tambahan lain pada dataset aslinya.)*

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
- **Visualisasi Hasil:** ![Hasil Query 1](images/query1_performa_kategori_delivered.png)
- **Insight & Rekomendasi:**
  - **Jaket** menjadi kategori paling unggul pada pesanan terkirim dengan **603 unit** dan total penjualan **Rp132.757.000**, sekaligus mencatat rata-rata rating tertinggi (**4,05**).
  - **Kemeja** berada di posisi kedua pendapatan (**Rp128.373.000** dari **487 unit**), namun memiliki rata-rata rating terendah di antara semua kategori (**3,95**), diikuti **Kaos / T-shirt** (**3,99** dari **542 unit** dan **Rp122.368.000**).
  - **Rekomendasi:** Pertahankan ketersediaan stok dan promosi untuk **Jaket**, sementara tim *product quality* perlu meninjau **Kemeja** dan **Kaos / T-shirt** agar kepuasan pelanggan pada pesanan terkirim meningkat.

### Query 2: Top 10 Produk Terlaris & Sisa Stok
- **Tujuan:** Menemukan 10 produk terlaris berdasarkan unit terjual dan total *revenue* dari pesanan valid (`order_status != 'cancelled'` dan `order_status != 'returned'`), lengkap dengan sisa stok saat ini.
- **File Query:** Lihat bagian `2. TOP 10 PRODUK TERLARIS & SISA STOK` di `queries/analysis_queries.sql`.
- **Visualisasi Hasil:** ![Hasil Query 2](images/query2_top10_produk_stok.png)'
- **Insight & Rekomendasi:**
  - **T-Shirt Graphic BajuKita (`PRD299`)** menempati urutan pertama unit terjual (**33 unit**, *revenue* **Rp13.167.000**) dengan sisa stok **168 unit**, disusul **Jacket Coach NusaBrand (`PRD221`)** (**32 unit**, *revenue* **Rp3.808.000**, sisa stok **34 unit**), **Kemeja Oxford Riang Apparel (`PRD280`)** (**32 unit**, *revenue* **Rp7.328.000**, sisa stok **150 unit**), dan **Topi Baseball SandangIndo (`PRD213`)** (**32 unit**, *revenue* **Rp6.368.000**, sisa stok **46 unit**).
  - Dari sisi nilai *revenue* tertinggi di daftar top 10, **Shirt Slim Fit Tropika Style (`PRD029`)** menghasilkan **Rp14.970.000** (**30 unit**) namun sisa stoknya paling tipis (**26 unit**), diikuti **Ikat Pinggang Kulit SandangIndo (`PRD189`)** (**Rp11.970.000**, **30 unit**, sisa stok **88 unit**).
  - **Rekomendasi:** Prioritaskan *restock* cepat untuk **`PRD029`** (stok tinggal 26 unit dengan *revenue* terbesar di daftar ini), **`PRD221`** (stok 34 unit), **`PRD213`** (stok 46 unit), dan **`PRD081`** (*Celana Jogger Kanvas Lokal*, 30 unit terjual, stok 48 unit) agar tidak kehabisan barang *fast-moving*.

### Query 3: Kategori dengan Rating Terendah
- **Tujuan:** Mengurutkan kategori dari rata-rata rating terendah (`ORDER BY rata_rata_rating ASC`) beserta jumlah ulasan (`COUNT(r.review_id)`) untuk mendeteksi potensi masalah kualitas produk.
- **File Query:** Lihat bagian `3. KATEGORI DENGAN RATING TERENDAH` di `queries/analysis_queries.sql`.
- **Visualisasi Hasil:** ![Hasil Query 3](images/query3_rating_terendah.png)
- **Insight & Rekomendasi:**
  - Rata-rata rating terendah berada pada **Kaos / T-shirt** (**3,92** dari **252 ulasan**) dan **Kemeja** (**3,94** dari **230 ulasan**), diikuti **Celana** (**4,00** dari **226 ulasan**).
  - Sebaliknya, rating tertinggi tercatat pada **Dress** (**4,10** dari **248 ulasan**), **Aksesoris** (**4,07** dari **258 ulasan**), dan **Jaket** (**4,05** dari **286 ulasan**).
  - **Rekomendasi:** Karena jumlah ulasan pada **Kaos / T-shirt** dan **Kemeja** cukup besar (lebih dari 200 ulasan tiap kategori), tim *customer experience & product quality* sebaiknya memeriksa keluhan dominan (seperti bahan, potongan/ukuran, atau foto produk) pada dua kategori tersebut.

### Query 4: Penjualan Kategori untuk Perencanaan Restock
- **Tujuan:** Menghitung total unit terjual dan nilai penjualan per kategori dari seluruh pesanan non-`cancelled` dan non-`returned` sebagai dasar perencanaan *restock* tim *buying*.
- **File Query:** Lihat bagian `4. PENJUALAN KATEGORI UNTUK RESTOCK` di `queries/analysis_queries.sql`.
- **Visualisasi Hasil:** ![Hasil Query 4](images/query4_penjualan_restock.png)
- **Insight & Rekomendasi:**
  - Pada seluruh pesanan aktif/valid (non-`cancelled` dan non-`returned`), **Jaket** tetap memimpin volume unit (**1.026 unit**, nilai jual **Rp223.984.000**), diikuti **Aksesoris** (**971 unit**, **Rp219.999.000**) dan **Celana** (**896 unit**, **Rp221.044.000**).
  - **Dress** berada di urutan keempat unit (**874 unit**, **Rp219.546.000**), **Kaos / T-shirt** **851 unit** (**Rp195.579.000**), dan **Kemeja** **824 unit** (**Rp216.616.000**).
  - **Rekomendasi:** Tim *buying* dapat mengalokasikan porsi pengadaan terbesar pada **Jaket**, **Aksesoris**, dan **Celana**, serta menjaga keseimbangan anggaran untuk **Kemeja** dan **Dress** yang memiliki nilai transaksi per unit relatif tinggi.

## 5. Cara Menjalankan
1. Buka MySQL Workbench dan hubungkan ke *database* proyek *e-commerce* fashion.
2. Buka file [`queries/analysis_queries.sql`](queries/analysis_queries.sql).
3. Jalankan setiap blok *query* sesuai kebutuhan analisis.
