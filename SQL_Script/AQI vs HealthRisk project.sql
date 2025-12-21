CREATE DATABASE IF NOT EXISTS Kolkata_Env_Mining;
USE Kolkata_Env_Mining;

-- Staging Table for Pollution
CREATE TABLE IF NOT EXISTS Staging_Pollution (
    record_date DATE,
    pm10 FLOAT,
    pm2_5 FLOAT,
    co FLOAT,
    no2 FLOAT,
    so2 FLOAT,
    ozone FLOAT,
    city VARCHAR(50),
    dummy_lag FLOAT, 
    dummy_poll_eff FLOAT, 
    dummy_virus FLOAT, 
    dummy_diwali FLOAT,
    dummy_hospital INT
);

-- Staging Table for Health 
CREATE TABLE IF NOT EXISTS Staging_Health (
    record_date DATE,
    district VARCHAR(50),
    respiratory_cases INT
);

-- The Final "Fact Table" (Cleaned & Joined Data)
CREATE TABLE IF NOT EXISTS Fact_Air_Health (
    fact_id INT AUTO_INCREMENT PRIMARY KEY,
    record_date DATE,
    pm2_5 FLOAT,
    no2 FLOAT,
    respiratory_cases INT,
    risk_category VARCHAR(20)
);

TRUNCATE TABLE Fact_Air_Health; 

INSERT INTO Fact_Air_Health (record_date, pm2_5, no2, respiratory_cases, risk_category)
SELECT 
    p.record_date,
    p.pm2_5,
    p.no2,
    h.respiratory_cases,
    CASE 
        WHEN p.pm2_5 > 90 THEN 'Critical'
        WHEN p.pm2_5 > 60 THEN 'Poor'
        ELSE 'Safe'
    END AS risk_category
FROM Staging_Pollution p
JOIN Staging_Health h ON p.record_date = h.record_date;

SELECT * FROM Fact_Air_Health LIMIT 5;

-- Forming the Star Schema
ALTER TABLE staging_pollution ADD PRIMARY KEY (record_date);
ALTER TABLE staging_health ADD PRIMARY KEY (record_date);
ALTER TABLE Fact_Air_Health 
ADD CONSTRAINT fk_pollution_actual 
FOREIGN KEY (record_date) REFERENCES staging_pollution(record_date);
ALTER TABLE Fact_Air_Health 
ADD CONSTRAINT fk_health_actual 
FOREIGN KEY (record_date) REFERENCES staging_health(record_date);

SELECT 
    record_date,
    pm2_5 AS "Pollution (Day 0)",
    -- LEAD looks 5 days into the future
    LEAD(respiratory_cases, 5) OVER (ORDER BY record_date) AS "Patients (Day +5)",
    
    -- This logic "mines" the data for the specific pattern
    CASE 
        WHEN pm2_5 > 100 AND LEAD(respiratory_cases, 5) OVER (ORDER BY record_date) > 60 
        THEN 'Confirmed Lag Correlation'
        ELSE '-'
    END AS Mining_Inference
FROM Fact_Air_Health
WHERE MONTH(record_date) IN (11, 12) -- Focusing on the Winter Smog months
ORDER BY record_date;

SELECT 
    record_date,
    respiratory_cases AS "Raw Daily Cases",
    -- Window Function for 7-Day Moving Average
    ROUND(
        AVG(respiratory_cases) OVER (ORDER BY record_date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 
    0) AS "7_Day_Moving_Avg"
FROM Fact_Air_Health;

SELECT 
    record_date,
    pm2_5,
    respiratory_cases,
    'Viral Outbreak Suspected' AS Anomaly_Type
FROM Fact_Air_Health
WHERE respiratory_cases > 80  -- High Patient Count
  AND pm2_5 < 100             -- "Safe" Pollution
ORDER BY record_date;

SELECT 
    -- Creating a new Feature: "Combined Toxicity"
    CASE 
        WHEN pm2_5 > 120 AND no2 > 80 THEN 'High Toxicity (Particulate + Gas)'
        WHEN pm2_5 > 90 OR no2 > 60 THEN 'Moderate Toxicity'
        ELSE 'Low Toxicity'
    END AS Toxicity_Score,
    COUNT(*) as Days_Count,
    ROUND(AVG(respiratory_cases),0) as Avg_Daily_Patients
FROM Fact_Air_Health
GROUP BY Toxicity_Score
ORDER BY Avg_Daily_Patients DESC;

SELECT 
    DAYNAME(record_date) as Day_Name,
    ROUND(AVG(pm2_5), 2) as Avg_Pollution,
    ROUND(AVG(respiratory_cases), 0) as Avg_Patients
FROM Fact_Air_Health
GROUP BY Day_Name
ORDER BY Avg_Pollution DESC;