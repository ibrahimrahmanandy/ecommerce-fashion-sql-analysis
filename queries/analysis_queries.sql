#"Tim manajemen pengen melihat performa tiap kategori produk (yang sudah dirapikan pakai CASE WHEN) dari sisi total unit terjual (quantity), 
#total nilai penjualan (subtotal_idr), dan rata-rata rating (rating) khusus dari pesanan yang berstatus 'delivered', 
#lalu diurutkan dari total nilai penjualan tertinggi."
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
sum(oi.quantity) as total_unit_terjual,
sum(oi.subtotal_idr) as total_penjualan,
ROUND(AVG(r.rating), 2) as rata_rata_rating
from orders o
inner join order_items oi
    on o.order_id = oi.order_id
inner join products p
    on oi.product_id = p.product_id
inner join reviews r
    on o.order_id = r.order_id
where o.order_status ='delivered'
group by kategori_rapi
order by sum(oi.subtotal_idr) desc;
