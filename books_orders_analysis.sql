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
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

-- Sample selects
SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- Import Data into Books Table
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock) 
FROM 'C:\\Users\\Samad\\Downloads\\Books.csv'
CSV HEADER;

-- Import Data into Customers Table
COPY Customers(Customer_ID, Name, Email, Phone, City, Country) 
FROM 'C:\\Users\\Samad\\Downloads\\Customers.csv' 
CSV HEADER;

-- Import Data into Orders Table
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount) 
FROM 'C:\\Users\\Samad\\Downloads\\Orders.csv'
CSV HEADER;

-- Queries:
-- 1) Retrieve all books in the "Fiction" genre:
SELECT Title, Genre FROM Books
WHERE Genre LIKE 'Fiction';

-- 2) Find books published after the year 1950:
SELECT Title, Published_Year FROM Books
WHERE Published_Year > 1950
ORDER BY Published_Year;

-- 3) List all customers from Canada:
SELECT Name, Country FROM Customers
WHERE Country = 'Canada';

-- 4) Show orders placed in November 2023:
SELECT COUNT(*) FROM Orders
WHERE Order_Date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrieve the total stock of books available:
SELECT SUM(Stock) AS Total_Stock FROM Books;

-- 6) Find the details of the most expensive book:
SELECT * FROM Books ORDER BY Price DESC LIMIT 1;

-- 7) Show all customers who ordered more than 1 quantity of a book:
SELECT c.Name, o.Quantity
FROM Orders o
INNER JOIN Customers c
  ON o.Customer_ID = c.Customer_ID
WHERE o.Quantity > 1
ORDER BY o.Quantity;

-- 8) Retrieve all orders where the total amount exceeds $20:
SELECT * FROM Orders
WHERE Total_Amount > 20
ORDER BY Total_Amount;

-- 9) List all genres available in the Books table:
SELECT DISTINCT(Genre) FROM Books;

-- 10) Find the book with the lowest stock:
SELECT * FROM Books ORDER BY Stock LIMIT 1;

-- 11) Calculate the total revenue generated from all orders:
SELECT SUM(Total_Amount) AS Total_Revenue FROM Orders;

-- Advanced Questions:
-- 1) Retrieve the total number of books sold for each genre:
SELECT b.Genre, SUM(o.Quantity) AS Total_Sold
FROM Orders o
INNER JOIN Books b ON o.Book_ID = b.Book_ID
GROUP BY b.Genre;

-- 2) Find the average price of books in the "Fantasy" genre:
SELECT AVG(Price) AS Avg_Price FROM Books
WHERE Genre = 'Fantasy';

-- 3) List customers who have placed at least 2 orders:
SELECT c.Name, COUNT(o.Order_ID) AS Order_Count
FROM Orders o
INNER JOIN Customers c ON o.Customer_ID = c.Customer_ID
GROUP BY c.Name
HAVING COUNT(o.Order_ID) > 2;

-- 4) Find the most frequently ordered book:
SELECT b.Title, COUNT(o.Book_ID) AS Most_Freq
FROM Orders o
INNER JOIN Books b ON o.Book_ID = b.Book_ID
GROUP BY b.Title
ORDER BY COUNT(o.Book_ID) DESC
LIMIT 1;

-- 5) Show the top 3 most expensive books of Fantasy Genre:
SELECT * FROM Books
WHERE Genre LIKE 'Fantasy'
ORDER BY Price DESC
LIMIT 3;

-- 6) Retrieve the total quantity of books sold by each author:
SELECT b.Author, SUM(o.Quantity) AS Total_Quantity
FROM Orders o
INNER JOIN Books b ON o.Book_ID = b.Book_ID
GROUP BY b.Author
ORDER BY SUM(o.Quantity) DESC;

-- 7) List the cities where customers who spent over $30 are located:
SELECT c.City, o.Total_Amount
FROM Orders o
INNER JOIN Customers c ON o.Customer_ID = c.Customer_ID
WHERE o.Total_Amount > 30;

-- 8) Find the customer who spent the most on orders:
SELECT c.Name, SUM(o.Total_Amount) AS Most_Spend
FROM Orders o
INNER JOIN Customers c ON o.Customer_ID = c.Customer_ID
GROUP BY c.Name
ORDER BY SUM(o.Total_Amount) DESC
LIMIT 1;

-- 9) Calculate the stock remaining after fulfilling all orders:
SELECT b.Book_ID, b.Title,
       b.Stock - COALESCE(SUM(o.Quantity), 0) AS Stock_Remaining
FROM Books b
LEFT JOIN Orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title, b.Stock;
