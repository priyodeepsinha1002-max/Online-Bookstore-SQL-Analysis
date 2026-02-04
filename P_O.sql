-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFE
	RENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

copy Books(Book_ID,Title,Author,Genre,Published_Year,Price,Stock) 
FROM 'D:/SQL/Satish dhawale/Project/Books.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');

copy Customers(Customer_ID,Name,Email,Phone,City,Country) 
FROM 'D:/SQL/Satish dhawale/Project/Customers.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');

copy Orders(Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount) 
FROM 'D:/SQL/Satish dhawale/Project/Orders.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');


-- 1 Retrieve all books in fiction genre

Select title 
from books 
where genre= 'Fiction';

-- 2 Find books published after the year 1950

Select * from books
where Published_Year> 1950;

-- 3 List all customers from the canada

select * from Customers
where country= 'Canada';

-- 4 Show orders placed in November 2023;
select * from Orders
where order_date between  '01-11-2023' and '30-11-2023';


SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;



-- 5  Retrieve the total stock of books available

Select sum(stock) as stock_total
from books;


-- 6 Find the details of the most expensive books
Select * 
from books
WHERE price = (SELECT MAX(price) FROM books);


Select * 
from books
order by price desc limit 1;


--7 Show all the customers who ordered more than 1 quantitiy of book

select * from orders
where quantity>1;

-- 8 Retrieve all the orders where the total amount exceeds $20

select * from orders
where total_amount> 20;

-- 9 List all the genres available in the books table

select genre, Title
from books;

Select distinct genre from books;


-- 10 Find the book with lowest available stock
Select * from books
order by stock asc limit 1;

-- 11 Calculate the total revenue generated from all orders;
Select sum(total_amount) as total
from orders;




