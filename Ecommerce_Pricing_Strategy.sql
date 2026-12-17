-- Category-Wise Pricing Performance.

-- 1) Which product categories have higher discounts and better customer engagement?

SELECT main_category, COUNT(*) AS total_products,
ROUND(AVG(actual_price),2) AS avg_actual_price,
ROUND(AVG(discounted_price),2) AS avg_discounted_price,
ROUND(AVG(discount_percentage),2) AS avg_discount,
ROUND(AVG(rating),2) AS avg_rating,
ROUND(AVG(rating_count),2) AS avg_rating_count
FROM amazon_pricing_data
GROUP BY main_category
ORDER BY avg_discount DESC;

-- Insights:
-- Electronics has the highest product count(490), followed by home & kitchen(447).
-- Electronics has the highest average actual price(₹10,418.08) and discounted price(₹6,225.87).
-- Home improvement offers the highest average discount of 57.5%.
-- Office products has the highest average customer rating of 4.31,with 31 products.
-- Electronics has an average rating of 4.08 despite having the highest product count.
-- Toys & Games has zero average discount.

-- Recommendations:
-- Focus on Electronics and Home & Kitchen categories because they contain the majority of products.
-- Review Electronics pricing strategies to improve customer ratings and competitiveness.
-- Analyise office products pricing strategies to understand thier higher customer satisfaction.
-- Avoid excessive discounts without checking thier impact on profitability.
-- Review categories with very few products before making major pricing decisions.

-- Important observation:
-- Categories with only 1&2 products have limited data, Their average ratings and discounts should 
-- not be treated as reliable category-Wide conclusions.

-- Discount VS Customer Demand Analysis

-- 2) Do higher discounts attract more customer intrest?

SELECT 
CASE WHEN discount_percentage < 20 THEN '0-20%'
WHEN discount_percentage < 40 THEN '20-40%'
WHEN discount_percentage < 60 THEN '40-60%'
WHEN discount_percentage < 80 THEN '60-80%'
ELSE '80%+'
END AS discount_band,
COUNT(*) AS total_products,
ROUND(AVG(rating_count),2) AS avg_rating_count
FROM amazon_pricing_data
GROUP BY 1
ORDER BY 1;

-- Insights:
-- 60–80% discount band has the highest average rating count (22,256.61), indicating stronger customer engagement.
-- 40–60% discount band has the highest number of products (449).
-- 20–40% discount band has an average rating count of 19,421.14.
-- 80%+ discount band has the lowest average rating count (9,856.50).
-- Higher discounts do not necessarily result in higher customer engagement.

-- Recommendations:
-- Focus promotional campaigns on the 60–80% discount range, while monitoring profitability.
-- Review products in the 80%+ discount range to understand their lower customer engagement.
-- Optimize discounts based on customer engagement rather than offering excessive discounts.
-- Analyze discount performance across individual product categories.

-- Important: 
-- Rating count is a proxy for customer engagement, not actual purchase demand

-- Discount VS Customer Rating Analysis

-- 3) Does increasing product discounts affect customer ratings?

SELECT 
CASE WHEN discount_percentage < 20 THEN '0-20%'
WHEN discount_percentage < 40 THEN '20-40%'
WHEN discount_percentage < 60 THEN '40-60%'
WHEN discount_percentage < 80 THEN '60-80%'
ELSE '80%+'
END AS discount_band,
COUNT(*) AS total_products,
ROUND(AVG(rating),2) AS avg_rating
FROM amazon_pricing_data
GROUP BY 1
ORDER BY 1;

-- Insights:
-- 0–20% discount band has the highest average customer rating of 4.16.
-- 20–40% discount band has an average rating of 4.13.
-- 40–60% discount band contains the highest number of products (449), with an average rating of 4.08.
-- 60–80% discount band has an average rating of 4.05.
-- 80%+ discount band has the lowest average rating of 4.03.

-- Recommendations:
-- Maintain competitive pricing in the 0–20% discount range to support customer satisfaction.
-- Focus on product quality and customer experience in high-discount categories.
-- Evaluate whether excessive discounts are affecting perceived product value.
-- Balance discount strategies with customer satisfaction instead of focusing only on higher discounts.

-- Top 10 Highest Discounted Products

-- 4) Which products offer the higher discounts?

SELECT product_name,category,actual_price,discounted_price,discount_percentage
FROM amazon_pricing_data
ORDER BY discount_percentage DESC
LIMIT 10;

-- Insight:
-- USB-C Adapter offers the highest discount of 94% (₹4,999 to ₹294).
-- Smartwatches offer discounts of 91% (₹19,999 to ₹1,799).
-- Mobile cases and USB cables offer discounts of 90%.
-- High discounts are concentrated mainly in Electronics and Computer Accessories.
-- These products may need pricing and profitability reviews.

-- Recommendations:
-- Review products offering discounts above 80% to ensure profitability.
-- Analyze whether high discounts are increasing product sales.
-- Monitor competitor pricing before offering extreme discounts.
-- Focus on products with good ratings and demand rather than providing unnecessary discounts.

-- Top 10 Most Popular Products

-- 5) Which Products have the highest customer engagement based on rating count?

SELECT product_name,main_category,rating,rating_count
FROM amazon_pricing_data
ORDER BY rating_count DESC
LIMIT 10;

-- Insights:
-- All top 10 products belong to the Electronics category.
-- AmazonBasics HDMI cables have the highest customer engagement, with a rating count of 426,973.
-- boAt BassHeads earphones show strong customer engagement, with approximately 363,713 ratings.
-- Redmi 9A and Redmi 9 Activ smartphones have rating counts of approximately 313,832–313,836.
-- AmazonBasics HDMI cables have the highest rating of 4.4, while the other listed products have ratings around 4.1.

-- Recommendations:
-- Prioritize high-engagement products in promotional campaigns.
-- Maintain competitive pricing for popular HDMI cables and earphones.
-- Monitor customer ratings and feedback to maintain product quality.
-- Avoid unnecessary discounts on products that already have strong customer engagement.

-- Note: Rating count represents customer engagement, not actual product sales.

-- Price Band Vs Customer Demand

-- 6) Which product price range receives the highest customer engagement?

SELECT price_band, COUNT(*) AS total_products,
ROUND(AVG(rating_count),2) AS avg_rating_count
FROM amazon_pricing_data
GROUP BY price_band
ORDER BY CASE price_band
WHEN 'under 500' THEN 1
WHEN '500-2000' THEN 2
WHEN '2000-10000' THEN 3
WHEN '10000+' THEN 4
END;

-- Insights:
-- The ₹500–₹2,000 price range has the highest average customer engagement, with 19,451.42 rating counts.
-- The ₹2,000–₹10,000 range follows closely, with 19,232.91 average rating counts.
-- The ₹500–₹2,000 price range contains the highest number of products (595).
-- Products priced under ₹500 have the lowest average engagement, at 12,306.95.
-- Products priced above ₹10,000 show relatively lower engagement, with 13,972.15 average rating counts.

-- Recommendations:
-- Focus promotional campaigns on products priced between ₹500 and ₹2,000.
-- Maintain competitive pricing for products in the ₹2,000–₹10,000 range.
-- Analyse why lower-priced products receive comparatively less customer engagement.
-- Review pricing strategies for products above ₹10,000 to improve customer interest.

-- Note: Rating count is used as a proxy for customer engagement and does not represent actual product sales.

-- Top 10 Highest Rated Products

-- 7) Which products have the highest customer ratings?

SELECT product_name,category,rating,rating_count
FROM amazon_pricing_data
ORDER BY rating DESC , rating_count DESC
LIMIT 10;

-- Insights:
-- The highest product rating is 5.0,achieved by products in the computer&Accessories category.
-- Water heaters in Home & Kitchen received a rating of 4.8, with the highest rating count of 53,803 among the listed products.
-- Air fryers received a rating of 4.8, with 3,964 ratings.
-- Electronics products such as screen protectors and smart TVs received ratings of 4.7.
-- Home & Kitchen products dominate the top-rated list, indicating strong customer satisfaction in this category.

-- Recommendations:
-- Promote highly rated products to attract more customers.
-- Prioritize products with both high ratings and high rating counts.
-- Analyse customer feedback to understand the reasons behind high product ratings.
-- Maintain product quality and customer satisfaction across top-performing categories.

-- Note: Products with very few ratings may not have enough customer feedback to establish consistent customer satisfaction.

-- Identifying Over-Discounted Products

-- 8) Which heavily discounted products have low customer ratings and low customer engagement?

SELECT product_name,category,discount_percentage,rating,rating_count
FROM amazon_pricing_data
WHERE discount_percentage > 60 AND rating < 4.0
ORDER BY rating_count
LIMIT 10;

-- Insights:
-- The identified products have discounts ranging from 63% to 80%, but their customer ratings are below 4.0.
-- The lowest-rated product has a rating of 3.1, despite an 80% discount.
-- Several USB cables appear in the results with discounts between 63% and 77%.
-- Home & Kitchen and Computers & Accessories products appear frequently in the results.
-- Some products have very low customer engagement, with rating counts as low as 2 and 6.

-- Recommendations:
-- Review products offering discounts above 60% but receiving low customer ratings.
-- Investigate customer complaints and product quality issues before increasing promotional discounts.
-- Reconsider discount strategies for products with consistently low customer engagement.
-- Focus on improving product quality and customer satisfaction rather than relying only on discounts.

-- Note: This query identifies products with high discounts and low ratings. Rating count is used as a proxy for customer engagement, not actual sales.

-- Discount Effectiveness by Category

-- 9) Which product categories offer higher discounts,and how does customer engagement compare across those categories?

SELECT main_category, COUNT(*) AS total_products,
ROUND(AVG(discount_percentage),2) AS avg_discount,
ROUND(AVG(rating_count),2) AS avg_rating_count
FROM amazon_pricing_data
GROUP BY main_category
ORDER BY avg_discount DESC;

-- Insights:
-- Home Improvement has the highest average discount of 57.5%, but it contains only 2 products.
-- Computers & Accessories offers an average discount of 53.09% across 373 products.
-- Electronics has an average discount of 49.91% and the highest average customer engagement (28,996.75).
-- Home & Kitchen has 447 products with an average discount of 40.17%.
-- Office Products offers a relatively low average discount of 12.35%.

-- Recommendations:
-- Review discount strategies in Computers & Accessories to ensure discounts generate sufficient customer engagement.
-- Focus on Electronics products because they show strong customer engagement.
-- Maintain competitive discounts in Home & Kitchen while monitoring customer response.
-- Avoid making major pricing decisions based on categories with very few products.
-- Optimize discount budgets by focusing on categories where discounts and customer engagement are both strong.

-- Note: Rating count is used as a proxy for customer engagement and does not represent actual product sales.

-- Overall Pricing Performance Summary

-- 10) What is the overall pricing performance and customer engagement across all products?

SELECT COUNT(*) AS total_products,
ROUND(AVG(actual_price),2) AS avg_actual_price,
ROUND(AVG(discounted_price),2) AS avg_discounted_price,
ROUND(AVG(discount_percentage),2) AS avg_discount_percentage,
ROUND(AVG(rating),2) AS avg_rating,
ROUND(AVG(rating_count),2) AS avg_rating_count
FROM amazon_pricing_data;

-- Insights:
-- The dataset contains 1,348 products after data cleaning.
-- The average actual price is ₹5,700.51, while the average discounted price is ₹3,310.27.
-- The overall average discount is 46.66%, indicating that products are offered at substantial discounts.
-- The average customer rating is 4.09, indicating generally positive customer feedback.
-- The average rating count is 17,656.85, showing customer engagement across the product portfolio.

-- Recommendations:
-- Review the overall discount strategy to identify opportunities to reduce unnecessary discounts.
-- Focus on maintaining customer satisfaction while optimizing product prices.
-- Identify products that perform well with lower discounts to improve pricing efficiency.
-- Monitor customer ratings and engagement regularly to support pricing decisions.
-- Prioritize products that maintain strong customer engagement without requiring excessive discounts.

-- Note: Rating count represents customer engagement and is not actual sales quantity.

























