-- =============================================
-- Project: Analyzing Industry Carbon Emissions
-- Source: DataCamp
-- Dataset: product_emissions (publicly available on nature.com)
-- =============================================


-- =============================================
-- Query 1: Total carbon footprint by industry group
-- Filters for the most recent year in the dataset using a subquery
-- Returns number of unique companies and total emissions per industry
-- =============================================
SELECT 
    industry_group, 
    COUNT(DISTINCT company) AS num_companies, 
    ROUND(SUM(carbon_footprint_pcf), 1) AS total_industry_footprint
FROM product_emissions
WHERE year = (SELECT MAX(year) FROM product_emissions)
GROUP BY industry_group
ORDER BY total_industry_footprint DESC;
