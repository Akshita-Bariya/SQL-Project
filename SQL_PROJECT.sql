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

select * from Customers;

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

select * from orders;

# 1. Retrieve all customers who live in 'New York'. 
select * from customers
where city = 'New York';

# 2. Find the total number of orders placed by each customer.
 select CustomerID, count(*) as Total_Number from orders
 group by CustomerId;
 

#3. Calculate the total amount spent by each customer. 
select customerId , sum(amount) as total_spent from orders
group by customerID;

#4. Retrieve the details of orders placed in February 2024.
select * from orders
where Orderdate between '2024-02-01' and '2024-02-28';
 
#5. Find the highest order amount and the corresponding customer. 
select c.name, o.amount from orders o
join customers c on 
o.CustomerID = c.CustomerID
order by o.amount desc
limit 1;

#6. List customers who have placed more than one order.
select CustomerID, count(*) as total_Order from orders
group by CustomerID
having count(*) > 1;

#7. Find the average order amount for all orders. 
select avg(amount) as avg_order_amount
from orders; 

#8. Find customers who have NOT placed any orders.
select customerId, count(*) as total_order from orders
group by customerID
having count(*) < 0;
  
#9. Find orders where the amount is greater than 200. 
select * from orders
where amount > '200';
 
#10. Find orders where amount is greater than 150 AND less than 400. 
select * from orders
where amount between 150 and 400;

#11. Find all customers who have placed at least one order. 
select * from orders o
where orderdate = (select min(OrderDate)
from orders 
where customerid = o.customerid);


#12. Find the customer with the highest total purchase amount. 
select customerid, sum(Amount) as Total_Purchase_Amount
from orders
group by CustomerID
order by Total_Purchase_Amount desc;

#13. Get orders placed after 01-03-2024.  
select * from orders
where OrderDate > 2024-03-01;

#14. Find customers who placed more than 1 order.
select customerid from orders
group by customerid
having count(*) > 1 ;

#15. List all orders sorted by amount in descending order. 
select * from orders
order by amount desc;

#16. Find the average order amount for each customer. 
select customerid, avg(amount) as Average_Amount from orders
group by customerid;


#17. Categorize orders as Low/Medium/High using CASE WHEN. 
select orderid, amount,
case
	when amount < 200 then 'Low'
    when amount between 200 and 400 then 'Medium'
    else 'High'
end as category from orders;

#18. Count number of orders per customer. 
select customerid, count(*) as Order_count
from orders
group by CustomerID;
 
#19. Display customers sorted by name alphabetically. 
select * from customers
order by Name asc;

#20. List customers whose names start with 'A'.  
select * from customers 
where Name like 'a%';

#21. Find total order amount for each customer.  
select CustomerID, sum(Amount) as total from orders
group by  CustomerID; 

#22. Display customer name and order amount; show 0 if NULL. 
select c.name, coalesce(sum(o.amount), 0) as amount
from customers c
left join orders o on c.CustomerID = o.CustomerID
group by c.name;


#23. Rename columns as Customer_Name and Total_Amount. 
select c.name as customer_name,
		sum(o.amount) as total_amount
from customers c
left join orders o on c.customerid = o.customerid
group by c.name;

#24. List all customers and their orders including those with no orders.  
select c.name, o.orderid, o.amount
from customers c
left join orders o on c.CustomerID = o.customerid;

#25. Get orders where amount is greater than 100 AND CustomerID = 2.
select * from orders
where amount > 100 and CustomerID = 2;




