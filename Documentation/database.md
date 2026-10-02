# Database Design

## 1. Customers

| Column        | Data Type    | Key    | Description                |
----------------------------------------------------------------------
| customer_id   | INT          | PK     | Unique customer identifier |
| customer_name | VARCHAR(100) |        | Customer name              |
| email         | VARCHAR(150) | UNIQUE | Customer email             |
| phone         | VARCHAR(20)  |        | Customer phone number      |
| address       | VARCHAR(255) |        | Customer address           |
| city          | VARCHAR(100) |        | Customer city              |
| state         | VARCHAR(100) |        | Customer state             |
| country       | VARCHAR(100) |        | Customer country           |
| age           | INT          |        | Customer age               |
| gender        | VARCHAR(20)  |        | Customer gender            |
| signup_date   | DATE         |        | Date customer registered   |

## 2. Categories

| Column        | Data Type    | Key    | Description                |
----------------------------------------------------------------------
| category_id   | INT          | PK     | Unique category identifier |
| category_name | VARCHAR(100) | UNIQUE | Category name              |
| description   | VARCHAR(255) |        | Category description       |

## 3. Products

| Column         | Data Type     | Key | Description               |
--------------------------------------------------------------------
| product_id     | INT           | PK  | Unique product identifier |
| category_id    | INT           | FK  | References categories     |
| product_name   | VARCHAR(150)  |     | Product name              |
| description    | TEXT          |     | Product description       |
| unit_price     | DECIMAL(10,2) |     | Selling price             |
| cost_price     | DECIMAL(10,2) |     | Product cost              |
| stock_quantity | INT           |     | Available stock           |
| brand          | VARCHAR(100)  |     | Product brand             |
| is_active      | BOOLEAN       |     | Whether product is active |
| created_date   | DATE          |     | Product creation date     |

## 4. Orders

| Column           | Data Type     | Key | Description             |
-------------------------------------------------------------------
| order_id         | INT           | PK  | Unique order identifier |
| customer_id      | INT           | FK  | References customers    |
| order_date       | DATETIME      |     | Date and time of order  |
| order_status     | VARCHAR(30)   |     | Order status            |
| shipping_address | VARCHAR(255)  |     | Delivery address        |
| total_amount     | DECIMAL(12,2) |     | Total order amount      |

## 5. Order Items

| Column        | Data Type     | Key | Description                  |
---------------------------------------------------------------------
| order_item_id | INT           | PK  | Unique order-item identifier |
| order_id      | INT           | FK  | References orders            |
| product_id    | INT           | FK  | References products          |
| quantity      | INT           |     | Quantity purchased           |
| unit_price    | DECIMAL(10,2) |     | Price at time of purchase    |
| discount      | DECIMAL(10,2) |     | Discount applied             |

## 6. Payments

| Column                  | Data Type     | Key    | Description               |
--------------------------------------------------------------------------------
| payment_id              | INT           | PK     | Unique payment identifier |
| order_id                | INT           | FK     | References orders         |
| payment_date            | DATETIME      |        | Payment date and time     |
| payment_method          | VARCHAR(50)   |        | Payment method            |
| amount                  | DECIMAL(12,2) |        | Amount paid               |
| payment_status          | VARCHAR(30)   |        | Payment status            |
| transaction_reference   | VARCHAR(100)  | UNIQUE | Transaction reference     |

## 7. Returns

| Column        | Data Type    | Key | Description              |
-----------------------------------------------------------------
| return_id     | INT          | PK  | Unique return identifier |
| order_item_id | INT          | FK  | References order_items   |
| return_date   | DATE         |     | Return date              |
| quantity      | INT          |     | Quantity returned        |
| reason        | VARCHAR(255) |     | Reason for return        |
| return_status | VARCHAR(30)  |     | Return status            |

## 8. Reviews

| Column      | Data Type  | Key | Description              |
-------------------------------------------------------------
| review_id   | INT        | PK  | Unique review identifier |
| customer_id | INT        | FK  | References customers     |
| product_id  | INT        | FK  | References products      |
| rating      | INT        |     | Rating from 1 to 5       |
| review_text | TEXT       |     | Customer review          |
| review_date | DATE       |     | Review date              |