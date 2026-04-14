CREATE DATABASE baitap_tonghop;
USE baitap_tonghop;

CREATE TABLE book(
	book_id CHAR(5) PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    book_quantity INT CHECK(book_quantity >= 0),
    book_borrow_price DECIMAL(10,5) DEFAULT(5000) 
);

ALTER TABLE book ADD COLUMN input_date DATE AFTER book_name;

CREATE TABLE borrow_book(
	book_id CHAR(5),
	borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    FOREIGN KEY(book_id) REFERENCES book(book_id),
    borrow_date DATE DEFAULT(CURDATE())
);