use ecommerce;
show tables;

## Top 10 Companies by Operating Margin
SELECT Name, Symbol, operating_margin_ttm, country
FROM ecommerce
ORDER BY operating_margin_ttm DESC
LIMIT 10;

##Average Price by Country
SELECT country, AVG(`price (USD)`) AS avg_price
FROM ecommerce
GROUP BY country
ORDER BY avg_price DESC;


##Companies with Negative Operating Margin
SELECT Name, Symbol, operating_margin_ttm, `price (USD)`, country
FROM ecommerce
WHERE operating_margin_ttm < 0
ORDER BY operating_margin_ttm ASC;

##Filter Companies with Price > 100 USD
SELECT Name, Symbol, `price (USD)`, country
FROM ecommerce
WHERE `price (USD)` > 100
ORDER BY `price (USD)` DESC;

## Find Lowest Margin Companies
SELECT Name, Symbol, operating_margin_ttm, country
FROM ecommerce
ORDER BY operating_margin_ttm ASC
LIMIT 5;

##Compare US vs China Average Margins
SELECT country, AVG(operating_margin_ttm) AS avg_margin
FROM ecommerce
WHERE country IN ('United States', 'China')
GROUP BY country;


## Count of Companies per Country
SELECT country, COUNT(*) AS company_count
FROM ecommerce
GROUP BY country
ORDER BY company_count DESC;






