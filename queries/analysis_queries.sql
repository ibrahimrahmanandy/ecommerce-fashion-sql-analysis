-- =====================================================================
-- 1. PERFORMA KATEGORI PRODUK (DELIVERED)
-- Menilai unit terjual, total penjualan, dan rata-rata rating tiap
-- kategori pada pesanan berstatus 'delivered'.
-- =====================================================================
SELECT
    CASE
        WHEN LOWER(p.category) = 'dress' THEN 'Dress'
        WHEN LOWER(p.category) IN ('kaos', 't-shirt') THEN 'Kaos / T-shirt'
        WHEN LOWER(p.category) IN ('jacket', 'jaket') THEN 'Jaket'
        WHEN LOWER(p.category) IN ('aksesoris', 'accessories') THEN 'Aksesoris'
        WHEN LOWER(p.category) IN ('pants', 'celana') THEN 'Celana'
        WHEN LOWER(p.category) IN ('shirt', 'kemeja') THEN 'Kemeja'
        ELSE p.category
    END AS kategori_rapi,
    SUM(oi.quantity) AS total_unit_terjual,
    SUM(oi.subtotal_idr) AS total_penjualan,
    ROUND(AVG(r.rating), 2) AS rata_rata_rating
FROM order_items oi
INNER JOIN orders o
    ON oi.order_id = o.order_id
INNER JOIN reviews r
    ON o.order_id = r.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
GROUP BY kategori_rapi
ORDER BY SUM(oi.subtotal_idr) DESC;

-- =====================================================================
-- 2. TOP 10 PRODUK TERLARIS & SISA STOK
-- Mengidentifikasi 10 produk terlaris (unit & revenue) dari pesanan
-- valid (non-cancelled & non-returned) beserta sisa stoknya.
-- =====================================================================
select 
p.product_id,
p.name as nama_produk,
sum(oi.quantity) as quantity,
sum(oi.subtotal_idr) as total_revenue,
p.stock as stok
from products p
inner join order_items oi
	on p.product_id = oi.product_id
inner join orders o
	on oi.order_id = o.order_id
where o.order_status != 'cancelled' and o.order_status != 'returned'
group by p.product_id,p.name,p.stock
order by quantity desc
limit 10;

-- =====================================================================
-- 3. KATEGORI DENGAN RATING TERENDAH
-- Memeringkatkan kategori dari rata-rata rating terendah beserta jumlah
-- ulasan untuk mendeteksi potensi masalah kualitas produk.
-- =====================================================================
select
case
	when lower(p.category)= 'dress' then 'Dress'
    when lower(p.category) in ('kaos' ,'t-shirt') then 'Kaos / T-shirt'
    when lower(p.category) in('jacket','jaket') then 'Jaket'
    when lower(p.category) in('aksesoris','accessories') then 'Aksesoris'
    when lower(p.category) in('pants' ,'celana') then 'Celana'
    when lower(p.category) in('shirt','kemeja') then 'Kemeja'
    else p.category 
end as kategori_rapi,
ROUND(AVG(r.rating), 2) as rata_rata_rating,
count(r.review_id) as jumlah_ulasan
from reviews r 
inner join products p
	on p.product_id = r.product_id
group by kategori_rapi
order by rata_rata_rating asc;

-- =====================================================================
-- 4. PERFORMA PENJUALAN KATEGORI UNTUK PERENCANAAN RESTOCK
-- Tujuan: Mengetahui kategori dengan unit terjual terbanyak dan nilai
--         penjualannya dari seluruh pesanan aktif/valid (non-cancelled
--         dan non-returned) untuk prioritas restock tim buying.
-- =====================================================================
SELECT
    CASE
        WHEN LOWER(p.category) = 'dress' THEN 'Dress'
        WHEN LOWER(p.category) IN ('kaos', 't-shirt') THEN 'Kaos / T-shirt'
        WHEN LOWER(p.category) IN ('jacket', 'jaket') THEN 'Jaket'
        WHEN LOWER(p.category) IN ('aksesoris', 'accessories') THEN 'Aksesoris'
        WHEN LOWER(p.category) IN ('pants', 'celana') THEN 'Celana'
        WHEN LOWER(p.category) IN ('shirt', 'kemeja') THEN 'Kemeja'
        ELSE p.category
    END AS kategori_rapi,
    SUM(oi.quantity) AS banyak_terjual,
    SUM(oi.subtotal_idr) AS total_nilai_jual
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status != 'cancelled'
  AND o.order_status != 'returned'
GROUP BY kategori_rapi
ORDER BY banyak_terjual DESC;
