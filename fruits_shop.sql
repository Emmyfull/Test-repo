-- Create database and tables (run this to initialize)
CREATE DATABASE IF NOT EXISTS fruits_shop;
USE fruits_shop;

CREATE TABLE IF NOT EXISTS fruits (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  image VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS cart (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT DEFAULT NULL,
  fruit_id INT,
  quantity INT DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (fruit_id) REFERENCES fruits(id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS payments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT DEFAULT NULL,
  method VARCHAR(50),
  account_number VARCHAR(100),
  amount DECIMAL(10,2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS address (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT DEFAULT NULL,
  name VARCHAR(100),
  telephone VARCHAR(50),
  location VARCHAR(100),
  street VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS comments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT DEFAULT NULL,
  name VARCHAR(100),
  message TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Insert 16 sample fruits (with reliable Wikimedia image URLs)
INSERT INTO fruits (name, price, image) VALUES
('Apple', 2.00, 'https://upload.wikimedia.org/wikipedia/commons/1/15/Red_Apple.jpg'),
('Banana', 1.00, 'https://upload.wikimedia.org/wikipedia/commons/8/8a/Banana-Single.jpg'),
('Orange', 1.50, 'https://upload.wikimedia.org/wikipedia/commons/c/c4/Orange-Fruit-Pieces.jpg'),
('Mango', 3.00, 'https://upload.wikimedia.org/wikipedia/commons/9/90/Hapus_Mango.jpg'),
('Pineapple', 2.50, 'https://upload.wikimedia.org/wikipedia/commons/c/cb/Pineapple_and_cross_section.jpg'),
('Watermelon', 4.00, 'https://upload.wikimedia.org/wikipedia/commons/f/f0/Watermelon.jpg'),
('Grapes', 2.00, 'https://upload.wikimedia.org/wikipedia/commons/1/1c/Red_grapes.jpg'),
('Papaya', 2.00, 'https://upload.wikimedia.org/wikipedia/commons/6/6b/Papaya_cross_section_BNC.jpg'),
('Strawberry', 3.00, 'https://upload.wikimedia.org/wikipedia/commons/2/29/PerfectStrawberry.jpg'),
('Kiwi', 2.50, 'https://upload.wikimedia.org/wikipedia/commons/d/d3/Kiwi_aka.jpg'),
('Cherry', 3.50, 'https://upload.wikimedia.org/wikipedia/commons/b/bb/Cherry_Stella444.jpg'),
('Avocado', 2.80, 'https://upload.wikimedia.org/wikipedia/commons/7/7a/Avocado_DSC_3491.jpg'),
('Pear', 2.20, 'https://upload.wikimedia.org/wikipedia/commons/3/3a/Pear_DS.jpg'),
('Plum', 2.40, 'https://upload.wikimedia.org/wikipedia/commons/6/6b/Plums.jpg'),
('Lychee', 3.00, 'https://upload.wikimedia.org/wikipedia/commons/9/99/Litchi_chinese.jpg'),
('Passionfruit', 2.90, 'https://upload.wikimedia.org/wikipedia/commons/9/9b/Passionfruit.jpg');
