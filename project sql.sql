-- Creating all tables
drop table if exists bookstore;
CREATE table bookstore(
	BOOK_ID serial PRIMARY KEY,
	Title varchar(100),
	Author varchar(100),
	Genre varchar(100),
	Published_Year int,
	Price numeric(10, 2),
	Stock int

);

select * from bookstore; 

CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone varchar(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);

select * from customers;

drop table if exists orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Bookstore(Book_ID),
    Order_Date date,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

select *from orders;

-- Import Data into Bookstore Table
COPY Bookstore(Book_ID, Title, Author, Genre, Published_Year, Price, Stock) 
FROM 'C:\Program Files\PostgreSQL\Books.csv' 
CSV HEADER;

-- Import Data into Customers Table
COPY Customers(Customer_ID, Name, Email, Phone, City, Country) 
FROM 'C:\Program Files\PostgreSQL\Customers.csv' 
CSV HEADER;


-- Import Data into Orders Table
-- directly done


-- 1) Retrieve all books in the "Fiction" genre:

select *from bookstore
	where genre = 'Fiction';

-- 2) Find books published after the year 1950:

select *from bookstore
	where published_year > 1950;

-- 3) List all customers from the Canada:

select *from customers
	where country = 'Canada';

-- 4) Show orders placed in November 2023:

select *from orders
	where order_date between '2023-11-01' and '2023-11-30'
	order by order_date asc;

-- 5) Retrieve the total stock of books available:

select sum(stock) as total_stock
	from bookstore;


-- 6) Find the details of the most expensive book:

select * from bookstore
	order by price desc LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:

select *from orders
	where quantity>1;

-- 8) Retrieve all orders where the total amount exceeds $20:

select * from orders 
	where total_amount>20;

-- 9) List all genres available in the Books table:

select DISTINCT genre
	from bookstore;	

-- 10) Find the book with the lowest stock:

select * from bookstore
	order by stock asc LIMIT 1;

-- 11) Calculate the total revenue generated from all orders:

select sum (total_amount) as revenue
	from orders;

--Retrieve the total number of books sold for each genre:

select bookstore.genre , sum(orders.quantity) as total_book_sold
	from orders
	join bookstore on bookstore.book_id = orders.book_id
	group by bookstore.genre;

-- 2) Find the average price of books in the "Fantasy" genre:


select avg(price) as avg_price
	from bookstore
	where genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders:

select customer_id, count(order_id)
	from orders
	group by customer_id
	having count(order_id) >=2;


-- 4) Find the most frequently ordered book:

select book_id, count(order_id) as most_frequent
	from orders
	group by book_id 
	order by most_frequent desc LIMIT 1;


-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :

select * from bookstore
	where genre='Fantasy'
	order by price desc LIMIT 3;


-- 6) Retrieve the total quantity of books sold by each author:

select bookstore.author, sum(orders.quantity) as total_book_sold
	from orders
	join bookstore on bookstore.book_id = orders.book_id
	group by bookstore.author;

-- 7) List the cities where customers who spent over $30 are located:

select distinct customers.city, orders.Total_Amount
	from orders
	join customers on customers.customer_id = orders.customer_id
	where Total_Amount>30;
	

-- 8) Find the customer who spent the most on orders:

select distinct customers.city, orders.Total_Amount
	from orders
	join customers on customers.customer_id = orders.customer_id
	where Total_Amount>30;

-- 8) Find the customer who spent the most on orders:

select customers.name, sum(orders.total_amount) as most_spent
	from orders
	join customers on customers.customer_id = orders.customer_id
	group by customers.customer_id , customers.name
	order by most_spent desc LIMIT 1;

--9) Calculate the stock remaining after fulfilling all orders:

SELECT bookstore.book_id, bookstore.title, bookstore.stock, COALESCE(SUM(orders.quantity),0) AS Order_quantity,  
	bookstore.stock- COALESCE(SUM(orders.quantity),0) AS Remaining_Quantity
FROM bookstore 
LEFT JOIN orders ON bookstore.book_id=orders.book_id
GROUP BY bookstore.book_id ORDER BY bookstore.book_id;


	