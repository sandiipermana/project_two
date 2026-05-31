\copy categories from '/mnt/c/Users/sandi/Downloads/files/categories.csv' DELIMITER ',' CSV HEADER;
\copy customers from '/mnt/c/Users/sandi/Downloads/files/customers.csv' DELIMITER ',' CSV HEADER;
\copy orders from '/mnt/c/Users/sandi/Downloads/files/orders.csv' DELIMITER ',' CSV HEADER;
\copy products from '/mnt/c/Users/sandi/Downloads/files/products.csv' DELIMITER ',' CSV HEADER;
\COPY order_items (item_id, order_id, product_id, quantity, unit_price) from '/mnt/c/Users/sandi/Downloads/files/order_items_clean.csv' DELIMITER ',' CSV HEADER;   
