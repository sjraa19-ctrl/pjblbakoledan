CREATE DATABASE IF NOT EXISTS bakol_edan CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bakol_edan;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS reviews, payments, order_items, orders, products, categories, settings, admins;
SET FOREIGN_KEY_CHECKS=1;
CREATE TABLE admins(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(100) NOT NULL,username VARCHAR(50) UNIQUE NOT NULL,email VARCHAR(120) UNIQUE NOT NULL,password_hash VARCHAR(255) NOT NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE categories(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(80) NOT NULL UNIQUE);
CREATE TABLE products(id INT AUTO_INCREMENT PRIMARY KEY,category_id INT NULL,name VARCHAR(120) NOT NULL,description TEXT,price INT NOT NULL DEFAULT 15000,stock INT NOT NULL DEFAULT 0,status ENUM('READY','SOLD OUT') NOT NULL DEFAULT 'SOLD OUT',image VARCHAR(255) NOT NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(category_id) REFERENCES categories(id) ON DELETE SET NULL);
CREATE TABLE orders(id INT AUTO_INCREMENT PRIMARY KEY,order_code VARCHAR(30) UNIQUE NOT NULL,customer_name VARCHAR(100) NOT NULL,phone VARCHAR(25) NOT NULL,address TEXT NOT NULL,note TEXT,total INT NOT NULL,status ENUM('Menunggu konfirmasi','Diproses','Dikemas','Selesai','Dibatalkan','Pre-order') DEFAULT 'Menunggu konfirmasi',created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE order_items(id INT AUTO_INCREMENT PRIMARY KEY,order_id INT NOT NULL,product_id INT NULL,product_name VARCHAR(120) NOT NULL,price INT NOT NULL,quantity INT NOT NULL,subtotal INT NOT NULL,FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE,FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE SET NULL);
CREATE TABLE payments(id INT AUTO_INCREMENT PRIMARY KEY,order_id INT NOT NULL,method ENUM('COD','TRANSFER') NOT NULL,amount INT NOT NULL,status VARCHAR(40) NOT NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(order_id) REFERENCES orders(id) ON DELETE CASCADE);
CREATE TABLE reviews(id INT AUTO_INCREMENT PRIMARY KEY,customer_name VARCHAR(100) NOT NULL,message TEXT NOT NULL,rating TINYINT NOT NULL DEFAULT 5,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE settings(setting_key VARCHAR(100) PRIMARY KEY,setting_value TEXT);
INSERT INTO categories(name) VALUES('Keripik Pisang');
INSERT INTO products(category_id,name,description,price,stock,status,image) VALUES
(1,'Original Asin','Camilan pisang rasa original asin.',15000,30,'READY','original-asin.jpg'),
(1,'Original Manis','Camilan pisang rasa original manis. Foto menggunakan foto original yang sama sesuai arahan.',15000,30,'READY','original-manis.jpg'),
(1,'Matcha','Camilan pisang dengan rasa matcha.',15000,0,'SOLD OUT','matcha.jpg'),
(1,'Cokelat','Camilan pisang rasa cokelat. Foto produk sementara karena foto khusus cokelat belum tersedia terpisah.',15000,0,'SOLD OUT','cokelat.jpg'),
(1,'Vanilla','Camilan pisang rasa vanilla.',15000,0,'SOLD OUT','vanilla.jpg'),
(1,'Tiramissu','Camilan pisang rasa tiramissu. Menggunakan foto paling kanan yang diunggah.',15000,0,'SOLD OUT','tiramissu.jpg');
INSERT INTO settings VALUES('store_whatsapp','08xxxxxxxxxx'),('store_email','admin@bakoledan.com');
-- Password demo: Admin123! ; hash dibuat dengan password_hash() saat setup-admin.php dijalankan.
