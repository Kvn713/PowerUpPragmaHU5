CREATE TABLE IF NOT EXISTS Role (
    unique_id BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL, 
    description VARCHAR(255),
    PRIMARY KEY (unique_id)
);
CREATE TABLE IF NOT EXISTS User (
    id_user BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    birthday VARCHAR(20) NOT NULL,
    address VARCHAR(255),
    phone VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(15,2),
    document VARCHAR(50) UNIQUE,
    role_id BIGINT,
    password VARCHAR(255) NOT NULL,
    PRIMARY KEY (id_user),
    FOREIGN KEY (role_id) REFERENCES Role(unique_id)
);

INSERT INTO Autenticacion.`Role` (unique_id, name, description) VALUES(1, 'ADMIN', 'Role Admin');
INSERT INTO Autenticacion.`Role` (unique_id, name, description) VALUES(2, 'ASESOR', 'Role Asesor for create new user');
INSERT INTO Autenticacion.`Role` (unique_id, name, description) VALUES(3, 'CLIENTE', 'Role Cliente for create new Loan Application');

INSERT INTO Autenticacion.`User`
(id_user, name, last_name, birthday, address, phone, email, salary, document, role_id, password)
VALUES(0, 'Kevin', 'Torres', '1995-09-17', 'calle falsa 123', '123456789', 'kevin713k@email.com', 1500000, '1000000000', 1, 'kevin123');

