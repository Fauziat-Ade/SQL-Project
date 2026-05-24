DROP DATABASE sales;

CREATE DATABASE sales;

USE sales;

-- creating customers table
CREATE TABLE Customers (
    Customer_Id INT PRIMARY KEY AUTO_INCREMENT,
    First_Name VARCHAR(255),
    Last_Name VARCHAR(255),
    Email_Address VARCHAR(255) UNIQUE,
    Number_Of_Complaint INT DEFAULT 0
);

-- Creating Companies Table
CREATE TABLE Companies (
    Company_Id INT PRIMARY KEY AUTO_INCREMENT,
    Company_Name VARCHAR(250),
    Headquaters_Phone_Number CHAR(14) UNIQUE
); 

-- Creating Items Table
CREATE TABLE Items (
    Item_Code VARCHAR(255) PRIMARY KEY NOT NULL,
    Item_Name VARCHAR(255),
    Unit_Price DECIMAL(10 , 2 ),
    Company_Id INT,
    FOREIGN KEY (Company_Id)
        REFERENCES Companies (Company_Id)
        ON DELETE CASCADE
);

-- Creating Sales Table 
CREATE TABLE Sales (
    Purchase_Number INT PRIMARY KEY AUTO_INCREMENT,
    Date_Of_Purchase DATE,
    Customer_Id INT,
    Item_Code VARCHAR(255),
    FOREIGN KEY (Customer_Id)REFERENCES Customers (Customer_Id)ON DELETE CASCADE,
    FOREIGN KEY (Item_code)REFERENCES Items (Item_Code)ON DELETE CASCADE
);