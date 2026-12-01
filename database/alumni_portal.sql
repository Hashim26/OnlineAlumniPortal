
CREATE DATABASE IF NOT EXISTS alumni_portal;

USE alumni_portal;

-- Alumni registration and profile
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    department VARCHAR(100),
    graduation_year INT,
    company VARCHAR(100)
);

-- Job opportunities
CREATE TABLE IF NOT EXISTS opportunities (
    id INT AUTO_INCREMENT PRIMARY KEY,
    company VARCHAR(100) NOT NULL,
    position VARCHAR(100) NOT NULL,
    description TEXT
);

USE alumni_portal;


SHOW TABLES;

SHOW TABLES FROM alumni_portal;