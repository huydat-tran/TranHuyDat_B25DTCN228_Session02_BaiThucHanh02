CREATE DATABASE info;
USE info;

CREATE TABLE PERSONS(
	personId INT PRIMARY KEY,
    last_and_first_name VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address_and_city VARCHAR(255) NOT NULL
);

CREATE TABLE HOBBY(
	id INT PRIMARY KEY,
    name VARCHAR(100) ,
    personID INT NOT NULL,
   
   	CONSTRAINT fk_hobby_person
    FOREIGN KEY(personID)
    REFERENCES PERSONS(personID),
    
    CONSTRAINT chk_name
    check(LENGTH(name) > 4)
);

ALTER TABLE persons
ADD COLUMN phone VARCHAR(15) NOT NULL
AFTER address;

ALTER TABLE persons
DROP COLUMN city;
