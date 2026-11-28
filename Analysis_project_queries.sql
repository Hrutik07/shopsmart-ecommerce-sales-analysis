--Q1:Total Row,Cancelled Order,black Reviews
SELECT 
		COUNT(*) AS TOTAL_ROW,
		SUM(CASE WHEN order_status='Cancelled' Then 1 else 0 end) as cancelled,
		sum(case when review_score is null then 1 else 0 end) as blank_reviews
		from [dbo].[ecommerce_clean];

--Q2:Total Order,Total Revenue of delivered order,avg order value
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status = 'Delivered' THEN order_value ELSE 0 END) AS total_revenue,
    SUM(CASE WHEN order_status = 'Delivered' THEN order_value ELSE 0 END)/
    SUM(CASE WHEN order_status = 'Delivered' THEN 1 ELSE 0 END) AS aov
FROM [dbo].[ecommerce_clean];


--Q3:Revenue by Month
select order_month,
	sum(CASE WHEN order_status='Delivered' then order_value else 0 end)  as revenue
from [dbo].[ecommerce_clean]
group by order_month
order by order_month;


--revenue by product category
select product_category,
	sum(CASE WHEN order_status='Delivered' then order_value else 0 end)  as revenue
from [dbo].[ecommerce_clean]
group by product_category
order by revenue desc;

--Q4:revenue by state
select customer_state,
	sum(CASE WHEN order_status='Delivered' then order_value else 0 end)  as revenue
from [dbo].[ecommerce_clean]
group by customer_state
order by revenue desc;


--Q5:lect top 5 product_name,
	sum(CASE WHEN order_status='Delivered' then order_value else 0 end)  as revenue
from [dbo].[ecommerce_clean]
group by product_name
order by revenue desc;
