CREATE DATABASE IF NOT EXISTS movie;
USE movie;

-- Table for Payment
CREATE TABLE IF NOT EXISTS payment (
    paymentid INT AUTO_INCREMENT PRIMARY KEY,
    propertyname VARCHAR(255),
    name VARCHAR(255),
    cardno VARCHAR(20),
    cardexpdate VARCHAR(10),
    cvc VARCHAR(5)
);

-- Table for Items
CREATE TABLE IF NOT EXISTS items (
    itemNo INT AUTO_INCREMENT PRIMARY KEY,
    itemName VARCHAR(255),
    description VARCHAR(255),
    itemImage VARCHAR(255),
    price DOUBLE
);

-- Table for Customer
CREATE TABLE IF NOT EXISTS customer (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(20),
    username VARCHAR(50),
    password VARCHAR(50)
);

-- Table for Inquiry
CREATE TABLE IF NOT EXISTS inquiry (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type VARCHAR(50),
    name VARCHAR(255),
    phone VARCHAR(20),
    email VARCHAR(255),
    nic VARCHAR(20),
    title VARCHAR(255),
    inquiry TEXT
);
