use shopping;

--1. Display all data from the shopping_behaviour_update table.
select * from shopping_behavior_updated;

--2. Count how many unique customers are in the dataset. 
select count(distinct Customer_ID) from shopping_behavior_updated;

--3. List all unique product categories available.
select Category ,count(Customer_id) as total_purchase from shopping_behavior_updated group by Category;

--4. Find the total revenue (sum of Purchase Amount).
select sum(Purchase_Amount_USD) as Total_Revenue from shopping_behavior_updated;

--5. Retrieve all transactions where the purchase amount is above 70 USD.
Select * from shopping_behavior_updated where Purchase_Amount_USD > 70;

--6. Find all purchases made during the "Winter" season. 
select * from shopping_behavior_updated where Season='Winter';

--7. Display the total number of customers who applied a discount.
select  count(distinct Customer_ID) as Total_Customers from shopping_behavior_updated where Discount_Applied='Yes';

--8. List all unique shipping types.
select Shipping_Type  from shopping_behavior_updated group by Shipping_Type;

--9. Show the minimum and maximum purchase amount in the dataset. 
select min(Purchase_Amount_USD) as Minimum_Purchase, max(Purchase_Amount_USD) as Maximum_Purchase from shopping_behavior_updated;

--10. Count the number of customers grouped by payment method. 
select Payment_Method , count(Customer_ID) as No_of_Customers from shopping_behavior_updated group by Payment_Method;

--11. Calculate total revenue, average review rating, and total number of customers. 
select sum(Purchase_Amount_USD) as Total_Revenue,avg(Review_Rating) as Average_Rating, Count(distinct Customer_ID) as Total_Customers from shopping_behavior_updated;

--12. Show total revenue and number of transactions per category. 
select Category, sum(Purchase_Amount_USD) as Total_Revenue, count(distinct Customer_id) as Number_of_Transactions from shopping_behavior_updated group by Category;

--13. Find the average purchase amount by shipping type. 
select Shipping_Type, avg(Purchase_Amount_USD) as Average_Amount from shopping_behavior_updated group by Shipping_Type;

--14. Determine which season generated the highest total revenue. 
select season,sum(Purchase_Amount_USD) as Maximum_Revenue from shopping_behavior_updated group by season order by Maximum_Revenue desc;

--15. Find the most popular payment method used by customers. 
select Payment_Method , count(distinct Customer_ID) as Total_Customers from shopping_behavior_updated group by Payment_Method order by Total_Customers desc;

--16. Calculate the average number of previous purchases by subscription status. 
select Subscription_Status,avg(Previous_Purchases) as Average_No_of_Purchases from shopping_behavior_updated group by Subscription_Status ;

--17. Identify which color of products generated the most revenue. 
select top 5 Color,sum(Purchase_Amount_USD) as Total_Revenue from shopping_behavior_updated group by Color order by Total_Revenue desc;

--19. Display total revenue and average review rating grouped by frequency of purchases.
select Frequency_of_Purchases , sum(Purchase_Amount_USD) as Total_Revenue,avg(Review_Rating) as Average_Review from shopping_behavior_updated group by Frequency_of_Purchases;

--20. Find top 3 locations with the highest total purchase amount. 
select top 3 Location,sum(Purchase_Amount_USD) as Total_Purchase_Amount from shopping_behavior_updated group by Location order by Total_Purchase_Amount desc;