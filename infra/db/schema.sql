CREATE TABLE users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(150),
  email VARCHAR(150) UNIQUE,
  password_hash VARCHAR(255),
  role ENUM('USER','ADMIN','DELIVERY'),
  phone VARCHAR(20),
  google_id VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE delivery_person (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  user_id BIGINT UNIQUE,
  pan_file VARCHAR(255),
  aadhar_file VARCHAR(255),
  vehicle_no VARCHAR(50),
  bank_account VARCHAR(50),
  upi_id VARCHAR(100),
  kyc_status ENUM('PENDING','APPROVED','REJECTED') DEFAULT 'PENDING',
  FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE categories (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE pricing_rules (
  id INT PRIMARY KEY AUTO_INCREMENT,
  role ENUM('USER','DELIVERY'),
  weight_from INT,
  weight_to INT,
  km_from INT,
  km_to INT,
  base_cost DECIMAL(10,2),
  addon_cost_per_unit DECIMAL(10,2)
);

CREATE TABLE orders (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  order_code VARCHAR(50) UNIQUE,
  user_id BIGINT,
  pickup_lat DECIMAL(10,7),
  pickup_lng DECIMAL(10,7),
  drop_lat DECIMAL(10,7),
  drop_lng DECIMAL(10,7),
  pickup_address TEXT,
  drop_address TEXT,
  weight INT,
  category_id INT,
  distance_km DECIMAL(8,2),
  estimated_cost DECIMAL(10,2),
  payment_mode ENUM('FULL','SPLIT','COLLECTOR'),
  payment_status ENUM('PENDING','PAID','PARTIAL','COLLECTED'),
  status ENUM('NEW','PROCESSED','ONGOING','DELIVERED','CANCELLED'),
  delivery_person_id BIGINT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id)
);
