CREATE TABLE IF NOT EXISTS Status (
    id_status INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS Loan_type (
    id_loan_type INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    minimum_amount DOUBLE NOT NULL,
    maximum_amount DOUBLE NOT NULL,
    interest_rate DOUBLE NOT NULL,
    automatic_validation BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS Application (
    id_application  VARCHAR(36) PRIMARY KEY,
    document VARCHAR(100) NOT NULL, 
    amount DOUBLE NOT NULL,
    term INT NOT NULL,
    email VARCHAR(255) NOT NULL,
    loan_type VARCHAR(100) NOT NULL,
    id_status INT NOT NULL,
    id_loan_type INT NOT NULL,
    
    FOREIGN KEY (id_status) REFERENCES Status(id_status),
    FOREIGN KEY (id_loan_type) REFERENCES Loan_type(id_loan_type)
);

INSERT INTO Solicitudes.Status (id_status, name, description) VALUES(0, 'Rejected', 'The application is in the Rejected status');

INSERT INTO Solicitudes.Status (id_status, name, description) VALUES(0, 'Manual Review', 'The application is in the Manual Review status');

INSERT INTO Solicitudes.Status (id_status, name, description) VALUES(0, 'Pending review', 'The application is in the Pending Review status');

INSERT INTO Solicitudes.Status (id_status, name, description) VALUES(0, 'Approved', 'The application is in the Approved status');

INSERT INTO Solicitudes.Loan_type (id_loan_type, name, minimum_amount, maximum_amount, interest_rate, automatic_validation) VALUES(0, 'Loan', 100000, 10000000, 3.5, FALSE);