SELECT * FROM dbo.sales;

--Total Revenue
SELECT sum(Amount) as Total_Revenue FROM sales;

--Top 5 State
SELECT Top 5 ship_state, cast(sum(Amount) as numeric(10,2)) as Total_Revenue FROM sales
Group by ship_state
order by Total_Revenue desc;

--Order Status Distribution
SELECT [Status], count(*) as orders FROM sales
group by [Status]
order by orders desc;

--Monthly Sales Trend
SELECT DATENAME(month, Date) as MONTH, round(sum(Amount),2) as Total_Revenue FROM sales
Group By DATENAME(month, Date)
Order BY Total_Revenue desc;

