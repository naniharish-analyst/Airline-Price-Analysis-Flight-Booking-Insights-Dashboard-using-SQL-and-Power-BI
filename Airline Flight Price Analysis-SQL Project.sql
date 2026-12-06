-- ==========================================
-- AIRLINE FLIGHT PRICE ANALYSIS
-- Database: data_analyst
-- Table: airlines_flights_data
-- Tool: MySQL
-- ==========================================

USE data_analyst;

-- ==========================================
-- 1. DATA EXPLORATION
-- ==========================================

SHOW TABLES;

SELECT *
FROM airlines_flights_data;

-- Total records
SELECT COUNT(*) AS total_records
FROM airlines_flights_data;

-- Check distinct airlines
SELECT DISTINCT airline
FROM airlines_flights_data;

-- Check travel classes
SELECT DISTINCT class
FROM airlines_flights_data;

-- Check stops
SELECT DISTINCT stops
FROM airlines_flights_data;

-- Check departure times
SELECT DISTINCT departure_time
FROM airlines_flights_data;

-- Check arrival times
SELECT DISTINCT arrival_time
FROM airlines_flights_data;


-- ==========================================
-- 2. KPI ANALYSIS
-- ==========================================

-- Total Flights
SELECT
    COUNT(flight) AS total_flights
FROM airlines_flights_data;

-- Average Ticket Price
SELECT
    ROUND(AVG(price), 2) AS average_ticket_price
FROM airlines_flights_data;

-- Minimum Ticket Price
SELECT
    MIN(price) AS minimum_price
FROM airlines_flights_data;

-- Maximum Ticket Price
SELECT
    MAX(price) AS maximum_price
FROM airlines_flights_data;

-- Average Days Left
SELECT
    ROUND(AVG(days_left), 2) AS average_days_left
FROM airlines_flights_data;


-- ==========================================
-- 3. AIRLINE ANALYSIS
-- ==========================================

-- Average Price by Airline

SELECT
    airline,
    COUNT(*) AS total_flights,
    ROUND(AVG(price), 2) AS average_price
FROM airlines_flights_data
GROUP BY airline
ORDER BY average_price DESC;


-- Flight Count by Airline

SELECT
    airline,
    COUNT(*) AS flight_count
FROM airlines_flights_data
GROUP BY airline
ORDER BY flight_count DESC;


-- ==========================================
-- 4. CLASS ANALYSIS
-- ==========================================

-- Economy vs Business Analysis

SELECT
    class,
    COUNT(*) AS total_flights,
    ROUND(AVG(price), 2) AS average_price
FROM airlines_flights_data
GROUP BY class
ORDER BY average_price DESC;


-- Maximum Price by Class

SELECT
    class,
    MAX(price) AS maximum_price
FROM airlines_flights_data
GROUP BY class;


-- ==========================================
-- 5. STOPS ANALYSIS
-- ==========================================

-- Average Price by Stops

SELECT
    stops,
    COUNT(*) AS total_flights,
    ROUND(AVG(price), 2) AS average_price
FROM airlines_flights_data
GROUP BY stops
ORDER BY average_price DESC;


-- Cheapest Price by Stops

SELECT
    stops,
    MIN(price) AS cheapest_price
FROM airlines_flights_data
GROUP BY stops;


-- ==========================================
-- 6. ARRIVAL TIME ANALYSIS
-- ==========================================

-- Average Price by Arrival Time

SELECT
    arrival_time,
    COUNT(*) AS total_flights,
    ROUND(AVG(price), 2) AS average_price
FROM airlines_flights_data
GROUP BY arrival_time
ORDER BY average_price DESC;


-- ==========================================
-- 7. DEPARTURE TIME ANALYSIS
-- ==========================================

-- Average Price by Departure Time

SELECT
    departure_time,
    COUNT(*) AS total_flights,
    ROUND(AVG(price), 2) AS average_price
FROM airlines_flights_data
GROUP BY departure_time
ORDER BY average_price DESC;


-- Most Common Departure Time

SELECT
    departure_time,
    COUNT(*) AS total_flights
FROM airlines_flights_data
GROUP BY departure_time
ORDER BY total_flights DESC;


-- ==========================================
-- 8. ROUTE ANALYSIS
-- ==========================================

-- Most Popular Routes (Top 10)

SELECT
    CONCAT(source_city, ' - ', destination_city) AS Route,
    COUNT(*) AS total_flights
FROM airlines_flights_data
GROUP BY source_city, destination_city
ORDER BY total_flights DESC
LIMIT 10;


-- Cheapest Routes (Top 5)

SELECT
    CONCAT(source_city, ' - ', destination_city) AS Route,
    ROUND(AVG(price), 2) AS average_price
FROM airlines_flights_data
GROUP BY source_city, destination_city
ORDER BY average_price ASC
LIMIT 5;


-- ==========================================
-- 9. BOOKING ANALYSIS
-- ==========================================

-- Days Left vs Average Ticket Price

SELECT
    days_left,
    COUNT(*) AS total_flights,
    ROUND(AVG(price), 2) AS average_price
FROM airlines_flights_data
GROUP BY days_left
ORDER BY days_left;


-- Flights Booked Within 7 Days

SELECT
    COUNT(*) AS flights_within_7_days,
    ROUND(AVG(price), 2) AS average_price
FROM airlines_flights_data
WHERE days_left <= 7;


-- Flights Booked More Than 30 Days in Advance

SELECT
    COUNT(*) AS flights_30_plus_days,
    ROUND(AVG(price), 2) AS average_price
FROM airlines_flights_data
WHERE days_left > 30;


-- ==========================================
-- 10. ADDITIONAL BUSINESS ANALYSIS
-- ==========================================

-- Overall Minimum and Maximum Price by Airline

SELECT
    airline,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price,
    ROUND(AVG(price), 2) AS average_price
FROM airlines_flights_data
GROUP BY airline
ORDER BY average_price DESC;


-- Airline and Class Price Comparison

SELECT
    airline,
    class,
    COUNT(*) AS total_flights,
    ROUND(AVG(price), 2) AS average_price
FROM airlines_flights_data
GROUP BY airline, class
ORDER BY airline, average_price DESC;
-- ==========================================
-- END OF PROJECT
-- ==========================================
