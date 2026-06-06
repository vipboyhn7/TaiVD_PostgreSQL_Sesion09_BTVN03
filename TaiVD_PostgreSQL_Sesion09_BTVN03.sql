create database session09;

create schema btvn03;

set search_path to btvn03;

create table products
(
    product_id     serial primary key,
    category_id    int,
    price          numeric,
    stock_quantity int
);

insert into products (category_id, price, stock_quantity)
select (random() * 20 + 1)::int,
       (random() * 5000000)::numeric,
       (random() * 100)::int
from generate_series(1, 100000);

--1. Tạo Clustered Index trên cột category_id
create index idx_products_category on products (category_id);
cluster products using idx_products_category;

--2. Tạo Non-clustered Index trên cột price
create index idx_products_price on products (price);

--3. Thực hiện truy vấn SELECT * FROM Products WHERE category_id = X ORDER BY price; và giải thích cách Index hỗ trợ tối ưu
explain analyze
select * from products
where category_id = 5
order by price;


select *
from products
order by product_id;