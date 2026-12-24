DROP DATABASE IF EXISTS eventdb;
CREATE DATABASE eventdb CHARACTER SET utf8mb4;
USE eventdb;

CREATE TABLE user (
  userId INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  phone VARCHAR(20),
  password VARCHAR(100) NOT NULL,
  isActive TINYINT NOT NULL DEFAULT 1,
  typeId INT NOT NULL DEFAULT 1
);

CREATE TABLE request (
  RequestId INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100), email VARCHAR(150), phone VARCHAR(20), event VARCHAR(60),
  date DATE, time TIME, description TEXT, venue VARCHAR(150), address VARCHAR(255),
  capacity INT, attendance INT, facilities VARCHAR(255), pay VARCHAR(30),
  budget DECIMAL(12,2), tickets VARCHAR(10)
);

CREATE TABLE contactus (
  messageId INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100), email VARCHAR(150), subject VARCHAR(200), message TEXT
);

INSERT INTO user (name, email, phone, password, typeId)
VALUES ('Admin', 'admin@gmail.com', '0112123123', 'admin123', 0);
