CREATE DATABASE EcommerceDB,

CREATE SCHEMA shop;

CREATE TABLE shop.Users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) CHECK(role IN ('Customer','Admin'))
);

CREATE TABLE shop.Categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
);

CREATE TABLE shop.Products (
    produc_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) CHECK(price > 0),
    stock INT CHECK(stock >= 0)
    category_id INTEGER,
    CONSTRAINT fk_products_categories
        FOREIGN KEY (category_id)
        REFERENCES shop.Categories(category_id)
        ON DELETE CASCADE
);

CREATE TABLE shop.Orders (
    order_id BIGSERIAL PRIMARY KEY,
    user_id INTEGER,
    order_date DATE NOT NULL,
    status VARCHAR(20) CHECK(status IN ('Pending','Shipped','Delivered','Cancelled')),
    CONSTRAINT fk_orders_users
        FOREIGN KEY (user_id)
        REFERENCES shop.Users(user_id)
        ON DELETE CASCADE
); 

CREATE TABLE shop.OrderDetails (
    order_detail_id BIGSERIAL PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INT CHECK(quantity > 0),
    price_each NUMERIC(10, 2) CHECK(price_each > 0),
    CONSTRAINT fk_orderdetails_orders
        FOREIGN KEY (order_id)
        REFERENCES shop.Orders(order_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_orderdetails_products
        FOREIGN KEY (product_id)
        REFERENCES shop.Products(product_id)
        ON DELETE CASCADE
);

CREATE TABLE shop.Payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id INTEGER,
    payment_date DATE NOT NULL,
    amount NUMERIC(10, 2) CHECK(amount >= 0),
    payment_date DATE NOT NULL,
    method VARCHAR(30) CHECK(method IN ('Credit Card','Momo','Bank Transfer','Cash')),
    CONSTRAINT fk_payments_orders
        FOREIGN KEY (order_id)
        REFERENCES shop.Orders(order_id)
        ON DELETE CASCADE
);
