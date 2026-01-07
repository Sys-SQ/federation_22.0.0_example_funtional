-- Crear tabla customer
CREATE TABLE IF NOT EXISTS customer(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    active INT NOT NULL
);

-- Insertar algunos registros
INSERT INTO customer (username, email, first_name, last_name, active) VALUES
('user1','user1@example.com','User','One',1),
('user2','user2@example.com','User','Two',1),
('user3','user3@example.com','User','Three',1);

-- Crear usuario 'user' accesible desde cualquier host
CREATE USER IF NOT EXISTS 'user'@'%' IDENTIFIED BY 'Auto@123';
GRANT ALL PRIVILEGES ON customer.* TO 'user'@'%';
FLUSH PRIVILEGES;
