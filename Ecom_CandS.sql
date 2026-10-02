create database e_commerce_customer_sales;
use e_commerce_customer_sales;
create table customers(
	customer_id int primary key,
	customer_name varchar(50),
    email varchar(150) unique key,
    phone int(10),
    address varchar(255),
    city varchar(50),
    state varchar(50),
    country varchar(50),
    age int,
    gender varchar(20),
    signup_date date
    );
create table categories(
		category_id int primary key,
        category_name varchar(150),
        Descriptiton varchar(500)
        );
create table products(
		product_id int primary key,
        category_id int,
        product_name varchar(200),
        description text(300),
        unit_price decimal(10,2),
        cost_price decimal(10,2),
        stock_qty int,
        brand varchar(100),
        is_active boolean,
        created_date date,
        foreign key (category_id) references categories(category_id)
    );
    
create table orders(
		order_id int primary key,
        customer_id int,
        order_date datetime,
        order_status varchar(30),
        shipping_address varchar(255),
        total_amount decimal(12,2),
        foreign key(customer_id)references customers(customer_id)
    );
    
create table order_items(
		order_item_id int primary key,
		order_id int,
        product_id int,
        quantity int,
        unit_price decimal(10,2),
        discount decimal(10,2),
        foreign key (order_id)references orders(order_id),
        foreign key(product_id)references products(product_id)
        );
        
create table payments(
			payment_id int primary key,
            order_id int,
            payment_date datetime,
            payment_method varchar(20),
            amount decimal(12,2),
            payment_status varchar(30),
            transaction_reference varchar(100) unique key,
			foreign key (order_id)references orders(order_id)
        );
create table returns(
			return_id int primary key,
            order_item_id int,
            return_date date,
            quantity int,
            reason varchar(255),
            return_status varchar(30),
            foreign key (order_item_id)references order_items(order_item_id)
        );
        
create table reviews(
			review_id int primary key,
            customer_id int,
            product_id int,
            rating int,
            review_text varchar(255),
            review_date datetime,
            foreign key (customer_id)references customers(customer_id),
            foreign key (product_id)references products(product_id)
            );
            
	
    