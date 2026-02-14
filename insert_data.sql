-- DATA INSERTION

--INSERT AUTHORS
INSERT INTO authors (author_name, nationality, birth_year)
VALUES ('J.K. Rowling', 'British', 1965);

INSERT INTO authors (author_name, nationality, birth_year)
VALUES ('George Orwell', 'British', 1903);

INSERT INTO authors (author_name, nationality, birth_year)
VALUES ('Haruki Murakami', 'Japanese', 1949);

INSERT INTO authors (author_name, nationality, birth_year)
VALUES ('Chimamanda Ngozi Adichie', 'Nigerian', 1977);

INSERT INTO authors (author_name, nationality, birth_year)
VALUES ('Gabriel Garcia Marquez', 'Colombian', 1927);


COMMIT;


--INSERT PUBLISHERS
INSERT INTO publishers (publisher_name, country, phone, email, estd_year)
VALUES ('Penguin Books', 'UK', '9876543210', 'info@penguin.com', 1935);

INSERT INTO publishers (publisher_name, country, phone, email, estd_year)
VALUES ('HarperCollins', 'USA', '9123456780', 'contact@harper.com', 1989);

INSERT INTO publishers (publisher_name, country, phone, email, estd_year)
VALUES ('Vintage Japan', 'Japan', '9988776655', 'hello@vintage.jp', 1954);

COMMIT;


--CATEGORIES
INSERT INTO categories (category_name, description)
VALUES ('Fiction', 'Fictional literary works');

INSERT INTO categories (category_name, description)
VALUES ('Mystery', 'Crime and mystery novels');

INSERT INTO categories (category_name, description)
VALUES ('Fantasy', 'Fantasy based novels');

INSERT INTO categories (category_name, description)
VALUES ('Classic', 'Classic literature');

COMMIT;



--BOOKS
INSERT INTO books (title, isbn, publisher_id, category_id, pages, total_copies, available_copies, price)
VALUES ('Harry Potter and the Sorcerer''s Stone', '9780747532699', 1, 3, 320, 5, 5, 499);

INSERT INTO books (title, isbn, publisher_id, category_id, pages, total_copies, available_copies, price)
VALUES ('1984', '9780451524935', 2, 4, 328, 4, 4, 399);

INSERT INTO books (title, isbn, publisher_id, category_id, pages, total_copies, available_copies, price)
VALUES ('Kafka on the Shore', '9781400079278', 3, 1, 505, 3, 3, 599);

INSERT INTO books (title, isbn, publisher_id, category_id, pages, total_copies, available_copies, price)
VALUES ('The Da Vinci Code', '9780307474278', 2, 2, 454, 6, 6, 450);

COMMIT;



--BOOK AUTHORS
INSERT INTO book_authors (author_id, book_id) VALUES (1, 1);
INSERT INTO book_authors (author_id, book_id) VALUES (2, 2);
INSERT INTO book_authors (author_id, book_id) VALUES (3, 3);
INSERT INTO book_authors (author_id, book_id) VALUES (5, 4);

COMMIT;



--MEMBERS
INSERT INTO members (member_name, email, phone, city, member_type, is_active)
VALUES ('Aarav Sharma', 'aarav@email.com', '9000000001', 'Delhi', 'Student', 'YES');

INSERT INTO members (member_name, email, phone, city, member_type, is_active)
VALUES ('Priya Mehta', 'priya@email.com', '9000000002', 'Mumbai', 'Regular', 'YES');

INSERT INTO members (member_name, email, phone, city, member_type, is_active)
VALUES ('Rahul Verma', 'rahul@email.com', '9000000003', 'Bangalore', 'Premium', 'YES');

COMMIT;



--TRANSACTIONS

--BOOK ISSUED -NOT RETURNED
INSERT INTO transactions (book_id, member_id)
VALUES (1, 1);

--BOOK RETURNED ON TIME(NO FINE)
INSERT INTO transactions (book_id, member_id, issue_date, due_date, return_date)
VALUES (
    2,
    2,
    SYSTIMESTAMP - 10,
    SYSTIMESTAMP - 3,
    SYSTIMESTAMP - 4
);


--BOOK RETUNED LATE(FINE)
INSERT INTO transactions (book_id, member_id, issue_date, due_date, return_date)
VALUES (
    3,
    3,
    SYSTIMESTAMP - 20,
    SYSTIMESTAMP - 10,
    SYSTIMESTAMP - 5
);
INSERT INTO transactions (book_id, member_id, issue_date, due_date, return_date)
VALUES (
    4,
    1,
    SYSTIMESTAMP - 30,
    SYSTIMESTAMP - 15,
    SYSTIMESTAMP - 5
);

COMMIT;

