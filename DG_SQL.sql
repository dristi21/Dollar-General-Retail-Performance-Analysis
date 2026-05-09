CREATE DATABASE dollar_general_analysis;
Use dollar_general_analysis;

SELECT COUNT(*) FROM quarterly_supply_chain;
SELECT Year, Quarter, Total_Stores 
FROM quarterly_supply_chain 
ORDER BY Year, Quarter;

INSERT INTO quarterly_supply_chain 
(Year, Quarter, Period_End, Total_Stores, New_Stores, Net_Sales_M, SGA_M, SGA_Per_Store_M, Sales_Per_Store_M)
VALUES
(2022, 'Q4', '2023-02-03', 18191, NULL, 10197, 2344, 0.129, 0.561),
(2023, 'Q4', '2024-02-02', 19104, NULL, 9854, 2357, 0.123, 0.516),
(2024, 'Q4', '2025-01-31', 20022, NULL, 10307, 2600, 0.130, 0.515),
(2025, 'Q4', '2026-01-30', 20774, NULL, 10910, 2770, 0.133, 0.525);

SELECT year, SUM(Net_Sales_M) as Net_Sales FROM quarterly_financials
GROUP BY Year
order by Sum(Net_Sales_M) desc;

Select Year, Quarter, Same_Store_Sales_Growth_Pct FROM quarterly_customer
order by Same_Store_Sales_Growth_Pct desc
LIMIT 1;

Select Year, Sum(New_Stores) as Total_New_Stores From quarterly_supply_chain
Group by year
Order by Sum(New_Stores) desc;

SELECT 
f.Year, 
f.Quarter, 
f.Period_End,
-- Financial story
f.Net_Sales_M, 
f.Gross_Profit_M,
f.Gross_Margin_Pct,
f.Operating_Profit_M,
f.Operating_Margin_Pct,
f.Net_Income_M,
f.SGA_M,
-- Supply chain story
s.Total_Stores, 
s.New_Stores,
s.Sales_Per_Store_M,
s.SGA_Per_Store_M,
-- Customer story
c.Same_Store_Sales_Growth_Pct,
c.Revenue_Growth_YoY_Pct
FROM quarterly_financials f
JOIN quarterly_supply_chain s
ON f.Year = s.Year 
AND f.Quarter = s.Quarter
JOIN quarterly_customer c
ON f.Year = c.Year 
AND f.Quarter = c.Quarter
ORDER BY f.Year, f.Quarter;
