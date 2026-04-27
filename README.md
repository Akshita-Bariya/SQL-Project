# SQL Project

## 📌 Project Overview

This project contains SQL queries designed to demonstrate database operations including data retrieval, filtering, aggregation, and joins.

## 🗂️ Project Structure

* SQL File: Contains all queries used in the project

## 🔍 Key Features

* Data Selection using SELECT statements
* Filtering using WHERE clause
* Sorting using ORDER BY
* Aggregation functions like COUNT, SUM, AVG
* Joins between multiple tables
* Grouping using GROUP BY

## 🛠️ Tools Used

* SQL (MySQL / PostgreSQL / SQL Server)

## 📊 Queries Included

```
create database project;

show tables;
# Customers Table :
create table Customers(
		CustomerID int primary key,
        Name varchar (50),
        Email varchar(50),
        City varchar(50)
);
insert into Customers values
(1, 'Alice Johnson', 'alice@example.com', 'New York'), 
(2, 'Bob Smith', 'bob@example.com', 'Los Angeles'), 
(3, 'Charlie Brown', 'charlie@example.com', 'Chicago'), 
(4, 'David Wilson', 'david@example.com', 'Houston'), 
(5, 'Emma Davis', 'emma@example.com', 'Phoenix');

select \* from Customers;

# orders Table :
create table orders(
		OrderID int primary key,
        CustomerID int,
        OrderDate Date,
        Amount int
);
insert into orders values
(101, 1, '2024-01-10', 150), 
(102, 2, '2024-02-15', 200.5), 
(103, 3, '2024-02-20', 320.75), 
(104, 1, '2024-03-05', 180), 
(105, 4, '2024-03-10', 500), 
(106, 5, '2024-03-15', 275.25), 
(107, 2, '2024-03-18', 100);

select \* from orders;

# 1. Retrieve all customers who live in 'New York'. 
select \* from customers
where city = 'New York';

# 2. Find the total number of orders placed by each customer.
 select CustomerID, count(\*) as Total\_Number from orders
 group by CustomerId;
 

#3. Calculate the total amount spent by each customer. 
select customerId , sum(amount) as total\_spent from orders
group by customerID;

#4. Retrieve the details of orders placed in February 2024.
select \* from orders
where Orderdate between '2024-02-01' and '2024-02-28';
 
#5. Find the highest order amount and the corresponding
```

## 🚀 How to Use

1. Open your SQL environment (MySQL, PostgreSQL, etc.)
2. Import the database
3. Run the queries from the SQL file



