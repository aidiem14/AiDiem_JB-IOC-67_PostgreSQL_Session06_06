create table orders (
	id serial primary key,
	customer_id int,
	order_date date,
	total_amount numeric(10,2)
);

insert into orders (customer_id, order_date, total_amount) values
(100, '2025-10-14', 50000000),
(101, '2025-11-02', 70000000),
(102, '2024-12-01', 30000000),
(103, '2023-09-04', 40000000),
(104, '2022-11-11', 60000000);

-- Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn (dùng SUM, COUNT, AVG) - Đặt bí danh cột lần lượt là total_revenue, total_orders, average_order_value
select sum(total_amount) as total_revenue, count(id) as total_orders, avg(total_amount) as average_order_value from orders;

-- Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm
select extract(year from order_date), sum(total_amount)
from orders
group by extract(year from order_date);

-- Chỉ hiển thị các năm có doanh thu trên 50 triệu
select extract(year from order_date), sum(total_amount) as "Doanh Thu" from orders group by extract(year from order_date) having sum(total_amount) > 50000000;

-- Hiển thị 5 đơn hàng có giá trị cao nhất
select * from orders order by total_amount DESC limit 5;