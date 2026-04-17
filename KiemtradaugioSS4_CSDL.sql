create database ShopManager;
use shopmanager;
Create table Categories (
	category_id int primary key auto_increment,
    Category_name varchar(255) not null
);
create table products(
	product_id int primary key auto_increment,
    product_name varchar(255) not null,
    price Decimal(8,2) check(price > 0),
    stock Int not null check(stock >=0),
    category_id int,
    foreign key (category_id) references Categories (category_id)
);
insert into Categories(Category_name) value
('Điện tử'),
('Thời trang');
insert into Products(product_name,price,stock,Category_id)
value
('iPhone 15','25000000','10','1'),
('Samsung S23','20000000','5','1'),
('Áo sơ mi nam','500000','50','2'),
('Giày thể thao','1200000','20','2');
set SQL_SAFE_UPDATES = 0;
Update Products
set price = 26000000
where product_id = 1;
Update Products
set stock = stock +10
where Category_id = 1;
Delete from Products
where Product_id = 4;
Delete from products
Where price < 1000000;
select * from products;
select * from products where stock > 15;