# FILS Software Development Methods - Homework #1

**Student Name:** Gladkykh Daria
**Student ID(from Teans):** 146501 
**Date:** 02.03.26

---

## Table of Contents

1. [Part 1: Class Diagram Implementation](#part-1-class-diagram-implementation)
   - [Database Schema](#database-schema)
   - [DAO Implementation](#dao-implementation)
   - [Java Application](#java-application)
2. [Part 2: Concurrent Programming](#part-2-concurrent-programming)
3. [E-Conference System - Business Modelling](#e-conference-system---business-modelling)
   - [Business Use Case Diagram](#business-use-case-diagram)
   - [Activity Diagrams](#activity-diagrams)
   - [Domain Model](#domain-model)

---

## Part 1: Class Diagram Implementation

### Requirements

Following the class diagram showing relationships between Person, Address, and CreditCard:

- Create a database and insert:
  - 5 Persons
  - 3 Addresses
  - 7 Credit Cards with appropriate connections
- Create a Java application that:
  - Connects to the database
  - Creates an ArrayList of Person objects initialized from database
  - Allows user to insert another Person with new Address and CreditCard
- Use DAOs for Address, Person, and CreditCard

### Database Schema

```sql
-- Create database tables
CREATE TABLE Address (
    address_id INT PRIMARY KEY AUTO_INCREMENT,
    street VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50),
    zip_code VARCHAR(10),
    country VARCHAR(50)
);

CREATE TABLE Person (
    person_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    address_id INT,
    FOREIGN KEY (address_id) REFERENCES Address(address_id)
);

CREATE TABLE CreditCard (
    card_id INT PRIMARY KEY AUTO_INCREMENT,
    card_number VARCHAR(16) NOT NULL UNIQUE,
    card_holder_name VARCHAR(100) NOT NULL,
    expiry_date DATE NOT NULL,
    cvv VARCHAR(4),
    person_id INT NOT NULL,
    FOREIGN KEY (person_id) REFERENCES Person(person_id)
);

-- Insert sample data
-- Addresses (3)
INSERT INTO Address (street, city, state, zip_code, country) VALUES
('123 Main Street', 'New York', 'NY', '10001', 'USA'),
('456 Oak Avenue', 'Los Angeles', 'CA', '90001', 'USA'),
('789 Pine Road', 'Chicago', 'IL', '60601', 'USA');

-- Persons (5)
INSERT INTO Person (first_name, last_name, email, phone, address_id) VALUES
('John', 'Doe', 'john.doe@email.com', '555-0101', 1),
('Jane', 'Smith', 'jane.smith@email.com', '555-0102', 1),
('Bob', 'Johnson', 'bob.johnson@email.com', '555-0103', 2),
('Alice', 'Williams', 'alice.williams@email.com', '555-0104', 3),
('Charlie', 'Brown', 'charlie.brown@email.com', '555-0105', 2);

-- Credit Cards (7)
INSERT INTO CreditCard (card_number, card_holder_name, expiry_date, cvv, person_id) VALUES
('1234567890123456', 'John Doe', '2026-12-31', '123', 1),
('2345678901234567', 'John Doe', '2025-10-31', '456', 1),
('3456789012345678', 'Jane Smith', '2027-05-31', '789', 2),
('4567890123456789', 'Bob Johnson', '2026-08-31', '321', 3),
('5678901234567890', 'Alice Williams', '2025-11-30', '654', 4),
('6789012345678901', 'Alice Williams', '2027-03-31', '987', 4),
('7890123456789012', 'Charlie Brown', '2026-06-30', '147', 5);