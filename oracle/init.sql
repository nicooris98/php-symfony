-- Crear usuario para la aplicación
CREATE USER app_user IDENTIFIED BY app_password;
GRANT CONNECT, RESOURCE TO app_user;
GRANT UNLIMITED TABLESPACE TO app_user;

-- Crear una tabla de ejemplo
CREATE TABLE app_user.product (
    id NUMBER GENERATED ALWAYS AS IDENTITY,
    name VARCHAR2(255) NOT NULL,
    price NUMBER(10,2),
    description CLOB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
);

-- Insertar datos de ejemplo
INSERT INTO app_user.product (name, price, description) VALUES ('Laptop', 999.99, 'High-performance laptop');
INSERT INTO app_user.product (name, price, description) VALUES ('Mouse', 25.50, 'Wireless mouse');
INSERT INTO app_user.product (name, price, description) VALUES ('Keyboard', 75.00, 'Mechanical keyboard');

COMMIT;