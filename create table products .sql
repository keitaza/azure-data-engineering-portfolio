create table products (
    product_id int not null primary key,
    products_name varchar(255) not null,
    Unit_in_stock int not null,
    sale_price decimal(10, 2) not null

);
insert into products (product_id, products_name, Unit_in_stock, sale_price) values
(1001, 'Chocolate milk cookie', 200, 1.50),
(1002, 'banana nut Muffin', 180, 2.50),
(1003, 'croissant ', 70, 1.75),
(1004, 'cheese Danish ', 55, 1.85),
(1005, 'cannoli', 112, 2.25),
(1006, 'sweet bread loaf', 32, 15.50),
(1007, 'strawberry macron', 98, 2.00),
(1008, 'cofffee cake', 25, 13.50),
(1009, 'carrot cake ', 15, 34.50),
(1010, 'chocolate covered doughnut', 80, 1.00),
(1011, 'blueberry muffin', 120, 2.75),
(1012, 'apple turnover', 60, 3.00),
(1013, 'lemon tart', 45, 4.50),
(1014, 'cinnamon roll', 90, 2.25),
(1015, 'raspberry scone', 30, 2.00);