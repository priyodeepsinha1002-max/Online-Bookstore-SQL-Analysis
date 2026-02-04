-- Advanced Queries

-- Retrieve the total number of books sold for each genre


-- Using joins

select
b.genre,
sum(o.quantity) as total_books
from books b 
join orders o
on b.book_id=o.book_id
group by b.genre;


-- Find the average price of books in the fantasy genre
select avg(price) as average
from books
where genre= 'Fantasy';


-- List customers who have placed at least two orders
select
c.name,
o.quantity
from customers c
join orders o
on c.customer_id= o.customer_id
where o.quantity>=2;
 

-- Find the most frequently ordered book
select Book_id, count(order_id) as order_count
from orders
group by book_id
order by order_count  desc;

-- adding book name
 select o.Book_id,b.title, count(o.order_id) as order_count
from orders o
join
books b 
on o.book_id=b.book_id
group by o.book_id, b.title
order by order_count desc limit 1;


-- Show the top 3 most expensive books of fantasy genre
Select title, max(price) as max_price
from books
where genre= 'Fantasy'
group by title
order by max_price desc limit 3;

-- Retrieve the total quantity of books sold by each author

Select 
sum(o.quantity) as total_quantity,
b.author
from orders o
join
books b
on o.book_id= b.book_id
group by b.author;

-- List the cities where customers who spent over $30 are located

select
c.city,
c.name,
o.total_amount
from customers c
join
orders o
on c.customer_id= o.customer_id
where o.total_amount>= 30;

-- Find the customer who spent the most on orders

select
c.customer_id,
c.name,
sum(o.total_amount) as total_spends
from customers c
join
orders o
on c.customer_id=o.customer_id
group by c.customer_id, c.name
order by total_spends desc limit 1;


--  Calculate the stock remaining after fulfilling all orders

Select
b.book_id,
b.title,
b.stock, 
coalesce(sum(o.quantity),0) As order_qnt,
b.stock-coalesce(sum(o.quantity),0) As rem_qnt
from books b
left join
orders o
on b.book_id=o.book_id
group by b.book_id;





SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;
