-- =====================================================================
-- 1. PERFORMA KATEGORI PRODUK (UNIT TERJUAL, PENJUALAN & RATING)
-- Tujuan: Mengetahui kategori mana yang paling menghasilkan pendapatan
--         dan memiliki kepuasan pelanggan terbaik pada pesanan 'delivered'.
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
