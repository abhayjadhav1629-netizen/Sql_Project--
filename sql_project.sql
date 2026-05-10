CREATE DATABASE OnlineBookstore;
use OnlineBookstore;

CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;
    
          -- Questions Solve Easy to medium level --
          
-- 1) Retrieve all books in the "Fiction" genre:
select * from Books
where genre = 'Fiction';

-- 2) Find books published after the year 1950:
select * from Books
where Published_Year >1950;

-- 3) List all customers from the Canada:
select * from customers
where Country ='Canada';

-- 4) Show orders placed in November 2023:
select * from orders
where Order_Date between '2023-11-01' and '2023-11-30'; 

-- 5) Retrieve the total stock of books available:
select sum(Stock) as total_stocks 
from Books;   

-- 6) Find the details of the most expensive book:
select * from Books
order by Price
limit 1;

-- 7) Show all customers who ordered more than 1 quantity of a book: 
select * from orders
where Quantity > 1 ;  

-- 8) Retrieve all orders where the total amount exceeds 200: 
select * from orders
where Total_Amount > 200 ; 

-- 9) List all  distinct genres available in the Books table:
select distinct Genre from Books; 

-- 10) Find the book with the lowest stock:
select * from books
order by Stock asc
limit 1; 

-- 11) Calculate the total revenue generated from all orders:
select sum(Price) as total_revenue from  Books ;  

-- 12) Retrieve the total number of books sold for each genre:
select b.Genre, sum(o.Quantity) as total_number from Books  b
join orders o 
on b.Book_ID = o.Book_ID
group by b.Genre;
  
-- 13) Find the average price of books in the "Fantasy" genre:
select avg(Price) as avg_price from Books
where Genre = 'Fantasy';

-- 14) List customers who have placed at least 2 orders:
select c.Customer_ID, c.Name , count(o.Order_ID)  from customers c 
join orders o 
on c.Customer_ID = o.Customer_ID
group by c.Customer_ID, c.Name
having count(o.Order_ID) >=2;   

-- 4) Find the most frequently ordered book:
select o.Book_id, b.title, count(o.order_id) from Books b
join Orders o on b.Book_ID = o.Book_ID
group by o.Book_ID
order by  COUNT(o.order_id) desc
limit 1;

-- 15) Show the top 3 most expensive books of 'Fantasy' Genre :
select * from Books
where Genre = 'Fantasy'
order by Price desc
limit 3;