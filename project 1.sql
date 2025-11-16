select * from retail_sale
limit 100
select count(*) from retail_sale
-- Data cleaning 
select * from retail_sale
where transactions_id is null
or sale_date is null 
or sale_time is null
or gender is null
or category is null
or quantity is null
or cogs is null
or total_sale is null

--data exploration

--how many sales we have
select count(*) as total_sales from retail_sale
--how many unique customer we have
select count(distinct customer_id)  from retail_sale
--how many cattegory we have
select distinct category from retail_sale

--data analysis & Business key problems and Answer
--Q1 write a sql query to retrieve all coulmns for sales made on '2022-11-05'
--Ans 
      select * from retail_sale
	  where sale_date = '2022-11-05'
--Q2 write a sql query to retrieve all transaction where the category is 'Clothing'
--and the Quantity  sold is more than 4 in the month of Nov-2022
--Ans
    select * from retail_sale
	where category = 'Clothing' 
	      and sale_date between '2022-11-01' and '2022-11-30'
		  and quantity >=4
--Q3 write a sql query to calaculate the total sales(total_sale) for each category
--Ans 
      select category , sum(total_sale)as total_sales from retail_sale
	  group by 1
--Q4 write a sql query to find the average age of customers who purchased items from the 'Beauty' category
--Ans
      select category , avg(age) from retail_sale
	  where category = 'Beauty'
	  group by 1
--Q5 write a sql query to find the total number of transactions(transaction_id) made by each gender in each category
--Ans
      select category , gender, count(transactions_id) from retail_sale
	  group by category, gender
	  order by category asc
	  
--Q6 write a sql query to find all transactions where the total_sale is greater than 1000.
--Ans 
     select * from retail_sale
	 where total_sale>1000
--Q7 write a sql query to calculate the average sale for each month. find out best selling month in each year
--Ans 
     select 
	 extract(YEAR from sale_date)as year,
	 extract(month from sale_date)as month,
	 avg(total_sale)as avg
	 from retail_sale
	 group by year , month
	 order by year ,avg desc
--Q8 write a sql query to find the top 5 customers based on the highest total slaes
--Ans
     select customer_id,sum(total_sale) as total_sales from retail_sale
	 group by customer_id
	 order by total_sales desc
	 limit 5
--Q9 write a sql query to find the number of unique customers who purchased items from each category
--Ans
     select category , count(distinct customer_id) from retail_sale
	 group by category
	 
--Q10 write a sql query to create each shift and number of order(example Morning<=12,Afternoon Between 12 & 17, Evening >17)
--Ans
     with hourly_sale as(
     select * , 
	 case
	    when extract(hour from sale_time)<12 then 'Morning'
		 when extract(hour from sale_time) between 12 and 17 then 'Afternoon'
		 else 'Evening'
		 end as shift
	 from retail_sale
	 )
	 select shift, count(*) from hourly_sale
	 group by shift