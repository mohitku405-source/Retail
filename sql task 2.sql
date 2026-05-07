create table retail (
	customer_id numeric,
	age numeric,
	gender varchar,
	income_bracket varchar,
	loyalty_program varchar,
	membership_years numeric,
	churned varchar,
	marital_status varchar,
	number_of_children numeric,
	education_level varchar,
	occupation varchar,
	transaction_id numeric,
	transaction_date date,
	product_id numeric,
	product_category varchar,
	quantity numeric,
	unit_price numeric,
	discount_applied numeric,
	payment_method varchar,
	store_location varchar,
	transaction_hour numeric,
	day_of_week varchar,
	week_of_year varchar,
	month_of_year varchar,
	avg_purchase_value numeric,
	purchase_frequency varchar,
	last_purchase_date date,
	avg_discount_used numeric,
	preferred_store varchar,
	online_purchases numeric,
	in_store_purchases numeric,
	avg_items_per_transaction numeric,
	avg_transaction_value numeric,
	total_returned_items numeric,
	total_returned_value numeric,
	total_sales	numeric,
	total_transactions numeric,
	total_items_purchased numeric,
	total_discounts_received numeric,
	avg_spent_per_category numeric,
	max_single_purchase_value numeric,
	min_single_purchase_value numeric,
	product_name varchar,
	product_brand varchar,
	product_rating numeric,
	product_review_count numeric,
	product_stock numeric,
	product_return_rate numeric,
	product_size varchar,
	product_weight numeric,
	product_color varchar,
	product_material varchar,
	product_manufacture_date date,
	product_expiry_date date,
	product_shelf_life numeric,
	promotion_id numeric,
	promotion_type varchar,
	promotion_start_date date,
	promotion_end_date date,
	promotion_effectiveness varchar,
	promotion_channel varchar,
	promotion_target_audience varchar,
	customer_zip_code numeric,
	customer_city varchar,
	customer_state varchar,
	store_zip_code numeric,
	store_city varchar,
	store_state varchar,
	distance_to_store numeric,
	holiday_season varchar,
	season varchar,
	weekend varchar,
	customer_support_calls numeric,
	email_subscriptions varchar,
	app_usage varchar,
	website_visits numeric,
	social_media_engagement varchar,
	days_since_last_purchase numeric

)
select * from retail
--"1.sum of online and offline purchases"
select sum(online_purchases)as online_purchases from retail-- online purchases--48940

select sum(in_store_purchases)as offline_purchases from retail-- offline purchases-- 49072

--"2. product category by sales"

select product_category, sum (total_sales) as sales
from retail
group by product_category
order by sales desc

--"3.Monthly sales trend"-- lowest to highest

select extract (Month from transaction_date) as month,sum (total_sales) sales 
from retail
group by month
order by sales 

--"4.avg product return rate"

select product_name,avg(product_return_rate) as avg_return_rate 
from retail
group by product_name

--"5.Which category gives maximum sales?"

select product_category, sum (total_sales)as sales
from retail
group by product_category