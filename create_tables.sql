-- LIBRARY MANAGEMENT SYSTEM - TABLE CREATION --

--AUTHORS TABLE
CREATE SEQUENCE author_seq START WITH 1;

CREATE TABLE authors(
    author_id NUMBER PRIMARY KEY,
    author_name VARCHAR2(100) NOT NULL,
    nationality VARCHAR2(50),
    birth_year NUMBER,
    created_date TIMESTAMP DEFAULT SYSTIMESTAMP);

CREATE OR REPLACE TRIGGER author_id_trigger
BEFORE INSERT ON authors
FOR EACH ROW
BEGIN
    :NEW.author_id := author_seq.NEXTVAL;
END;
/

-- PUBLISHERS TABLE
CREATE SEQUENCE publisher_seq START WITH 1;

CREATE TABLE publishers(
    publisher_id NUMBER PRIMARY KEY,
    publisher_name VARCHAR2(100) NOT NULL,
    country VARCHAR2(50),
    phone varchar2(10) CHECK(LENGTH(phone)=10),
    email VARCHAR2(100),
    estd_year NUMBER
);


CREATE OR REPLACE TRIGGER publisher_id_trigger
BEFORE INSERT ON publishers
FOR EACH ROW 
BEGIN
    :NEW.publisher_id := publisher_seq.NEXTVAL;
END;
/


--CATEGORIES TABLE
CREATE SEQUENCE category_seq START WITH 1;

CREATE TABLE categories(
    category_id NUMBER PRIMARY KEY,
    category_name VARCHAR2(50) NOT NULL UNIQUE,
    description CLOB
);

CREATE OR REPLACE TRIGGER category_id_trigger
BEFORE INSERT ON categories
FOR EACH ROW
BEGIN
    :NEW.category_id := category_seq.NEXTVAL;
END;
/


-- BOOKS TABLE

CREATE SEQUENCE book_seq START WITH 1;

CREATE TABLE books(
    book_id NUMBER PRIMARY KEY,
    title VARCHAR2(200) NOT NULL,
    isbn VARCHAR2(13) UNIQUE NOT NULL,
    publisher_id NUMBER REFERENCES publishers(publisher_id),
    category_id NUMBER REFERENCES categories(category_id),
    pages NUMBER,
    total_copies NUMBER DEFAULT 1,
    available_copies NUMBER DEFAULT 1,
    price NUMBER(10,2),
    languages VARCHAR2(30) DEFAULT 'ENGLISH'
);

CREATE OR REPLACE TRIGGER book_id_trigger
BEFORE INSERT ON books
FOR EACH ROW
BEGIN
    :NEW.book_id := book_seq.NEXTVAL;
END;
/

--BOOK AUTHORS

CREATE TABLE book_authors(
    author_id NUMBER REFERENCES authors(author_id),
    book_id NUMBER REFERENCES books(book_id),
    PRIMARY KEY(author_id,book_id)
);


-- MEMBERS

CREATE SEQUENCE member_seq START WITH 1;

CREATE TABLE members(
    member_id NUMBER PRIMARY KEY,
    member_name VARCHAR2(100) NOT NULL,
    email VARCHAR2(300) UNIQUE NOT NULL,
    phone VARCHAR2(15) NOT NULL,
    city VARCHAR2(20),
    member_type VARCHAR2(50),
    is_active VARCHAR2(20)
);

CREATE OR REPLACE TRIGGER member_id_trigger
BEFORE INSERT ON members
FOR EACH ROW
BEGIN
    :NEW.member_id := member_seq.NEXTVAL;
END;
/


-- TRANSACTIONS

CREATE SEQUENCE transaction_seq START WITH 1;

CREATE TABLE transactions(
    transaction_id NUMBER PRIMARY KEY,
    book_id NUMBER REFERENCES books(book_id),
    member_id NUMBER REFERENCES members(member_id),
    issue_date  TIMESTAMP DEFAULT SYSTIMESTAMP,
    due_date TIMESTAMP DEFAULT (SYSTIMESTAMP + 14),
    return_date TIMESTAMP,
    fine_amount NUMBER DEFAULT 0,
    status VARCHAR2(20) DEFAULT 'ISSUED'
);

CREATE OR REPLACE TRIGGER transaction_id_trigger
BEFORE INSERT ON transactions
FOR EACH ROW
BEGIN
    :NEW.transaction_id := transaction_seq.NEXTVAL;
END;
/


CREATE OR REPLACE TRIGGER fine_amount_trigger
BEFORE UPDATE OF return_date ON transactions
FOR EACH ROW
BEGIN
    IF :NEW.return_date IS NOT NULL THEN

       :NEW.status := 'RETURNED';

       IF :NEW.return_date > :NEW.due_date THEN
          :NEW.fine_amount :=
            20*TRUNC(:NEW.return_date- :NEW.due_date);
       ELSE
            :NEW.fine_amount :=0;
       END IF;
    END IF;
END;
/



