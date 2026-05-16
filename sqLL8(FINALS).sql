CREATE DATABASE OnlineBookStore;
DROP DATABASE OnlineBookStore;

\c OnlineBookStore;

DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
	Book_ID	SERIAL PRIMARY KEY,
	Title VARCHAR(200) NOT NULL,
	Author VARCHAR(200) NOT NULL,
	Genre VARCHAR(200) NOT NULL,
	Published_Year INT NOT NULL,
	Price NUMERIC(10,2) NOT NULL,
	Stock INT 
);

DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers(
	Customer_ID	SERIAL PRIMARY KEY,
	Name VARCHAR(100) NOT NULL,
	Email VARCHAR(200) NOT NULL,
	Phone INT UNIQUE,
	City VARCHAR(100) NOT NULL,
	Country	VARCHAR(100) NOT NULL
);

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
	Order_ID SERIAL	PRIMARY KEY,
	Customer_ID	INT	REFERENCES Customers(Customer_ID),
	Book_ID	INT	REFERENCES Books(Book_ID),
	Order_Date DATE ,
	Quantity INT NOT NULL,
	Total_Amount NUMERIC(10,2) NOT NULL
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'C:\\Users\\Acer\\Desktop\\Books.csv'
CSV HEADER;

COPY Customers(Customer_ID, Name, Email, Phone, City, Country)
FROM 'C:\\Users\\Acer\\Desktop\\Customers.csv'
CSV HEADER;

COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'C:\\Users\\Acer\\Desktop\\Orders.csv'
CSV HEADER;


-- 1) RETREIVE ALL BOOKS IN 'FICTION' GENRE
SELECT * FROM Books WHERE Genre = 'Fiction';


-- 2) FIND BOOKS PUBLISHED AFTER THE YEAR 1950
SELECT title, author, genre FROM Books WHERE published_year > 1950;


-- 3) LIST ALL CUSTOMERS FROM THE CANADA
SELECT Name, Email, Phone, City, Country FROM Customers WHERE Country = 'Canada';


-- 4) SHOW ORDERS PLACED IN NOVEMBER 2023
SELECT * FROM Orders WHERE Order_date BETWEEN '2023-11-01' AND '2023-11-30';


-- 5) RETREIVE THE TOTAL STOCKS OF BOOKS AVAILABLE
SELECT SUM(Stock) AS total_stock FROM Books;


-- 6) FIND DETAILS OF THE MOST EXPENSIVE BOOKS
SELECT * FROM Books ORDER BY Price DESC LIMIT 1; 


-- 7) SHOW ALL CUSTOMERS WHO ORDERED MORE THAN 1 QUANTITY OF BOOK
SELECT C.Name, O.Quantity
FROM Customers C
INNER JOIN
Orders O
ON C.Customer_ID = O.Customer_ID;


-- 8) RETREIVE ALL ORDERS WHERE THE TOTAL AMOUNT EXCEEDS $20
SELECT * FROM Orders WHERE Total_Amount > 20;


-- 9) LIST ALL GENRES AVAILABLE IN THE BOOKS TABLE
SELECT DISTINCT(Genre) FROM Books;


-- 10) FIND THE BOOK WITH LOWEST STOCK
SELECT * FROM Books ORDER BY Stock ASC LIMIT 10;
SELECT * FROM Books WHERE Stock = 0;


-- 11) CALCULATE THE TOTAL REVENUE GENERATED FROM ALL ORDERS
SELECT SUM(Total_Amount) AS Total_Revenue FROM Orders;


-- 12) RETRIEVE THE TOTAL NUMBER OF BOOKS SOLD FOR EACH GENRE
SELECT b.Genre, SUM(o.Quantity) AS Total_Books_Sold_Genre_Wise
FROM Orders o
JOIN Books b
ON o.Book_id = b.Book_id
GROUP BY b.Genre;


-- 13) FIND THE AVERAGE PRICE OFF BOOK IN 'FANTASY' GENRE
SELECT AVG(Price) AS Average_Price FROM Books WHERE Genre = 'Fantasy';


-- 14) LIST CUSTOMERS WHO HAVE PLACED ATLEAST 2 ORDERS
SELECT C.Name, O.Quantity 
FROM Customers C
JOIN
Orders O
ON C.Customer_ID = O.Customer_ID WHERE quantity >= 2; 

SELECT Customer_ID, COUNT(Order_ID) AS Order_Count FROM Orders GROUP BY Customer_ID HAVING COUNT(Order_ID) >= 2;


-- 15) FIND THE MOST FREQUENTLY ORDERED BOOK
SELECT Book_ID, COUNT(Order_ID) AS Order_count2 FROM Orders GROUP BY Book_ID ORDER BY COUNT(Order_ID) DESC LIMIT 5;


-- 16) SHOW THE TOP 3 MOST EXPENSIVE BOOKS OF 'FANTASY' GENRE
SELECT Title, Author, Genre, Price FROM Books WHERE Genre = 'Fantasy' ORDER BY Price DESC LIMIT 3;


-- 17) RETREIVE THE TOTAL QUANTITY OF BOOKS SOLD BY EACH AUTHOR
SELECT B.Author, SUM(O.Quantity) AS Total_Books_Sold
FROM Books B
JOIN Orders O
ON B.Book_ID = O.Book_Id
GROUP BY B.Author;


-- 18) LIST ALL THE CITIES WHERE CUSTOMERS WHO SPENT OVER $30 ARE LOCATED
SELECT DISTINCT C.City, O.Total_Amount AS Over_30_Spent
FROM Customers C
JOIN
Orders O
ON C.Customer_ID = O.Customer_ID WHERE O.Total_Amount > 30;


-- 19) FIND THE CUSTOMERS WHO SPENT THE MOST ON ORDERS
SELECT DISTINCT C.Customer_ID, C.Name, SUM(O.Total_Amount) AS Spent
FROM Customers C
JOIN
Orders O
ON C.Customer_ID = O.Customer_ID 
GROUP BY C.Customer_ID, C.Name
ORDER BY Spent DESC;


-- 20) CALCULATE THE STOCK REMAINING AFTER FULFILLING ALL ORDEDRS
SELECT SUM(B.Stock) AS Total_Stock, SUM(O.Quantity) AS Delivered_Stock
FROM Books B
JOIN Orders O
ON B.Book_Id = O.Book_ID;

SELECT B.Book_ID, B.Title, B.Stock, COALESCE(SUM(Quantity), 0) AS Order_Quantity
, B.Stock - COALESCE(SUM(Quantity), 0) AS Remaining_Quantity
FROM Books B
LEFT JOIN Orders O 
ON B.Book_ID = O.Book_ID
GROUP BY B.Book_ID ORDER BY B.Book_ID;