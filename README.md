
# 🌬️ The 120-Hour Echo: A Decadal-Scale Analysis of Kolkata’s Urban Breath

**A Research Project in Data Engineering & Epidemiological Data Mining**

---

## 📌 Executive Abstract

While urban air quality reports are common, the **latency** between a pollution spike and its clinical impact on a city's healthcare infrastructure is rarely quantified at a granular level.

**"The 120-Hour Echo"** is an independent data warehousing and mining project that investigates the relationship between Kolkata’s air toxicity (PM2.5/NO2) and respiratory hospital admissions throughout 2023. By architecting a custom **SQL Star Schema** and deploying **Python-driven ETL**, this project mathematically isolates a **5-day (120-hour) lag** in health outcomes, uncovers the **"Sunday Paradox"** of weekend pollution, and successfully filters biological anomalies (like the 2023 Adenovirus outbreak) from environmental smog risks.

---

## 🛠️ The Technical "Heavy Work" (Architecture)

This project is built on the principle of **Referential Integrity**. Unlike a flat spreadsheet analysis, this work utilizes a professional-grade Data Warehouse Architecture to ensure a "Single Source of Truth."

### 1. The Star Schema Design

To move from "Raw Data" to "Insight," I designed a relational model that anchors every hospital visit to its specific environmental context.

* **Fact Table (`Fact_Air_Health`):** The central hub containing daily metrics of particulates and patient triage counts.
* **Dimensions (`staging_pollution`, `staging_health`):** These serve as the descriptive attributes, allowing for high-performance **OLAP (Online Analytical Processing)**.
* **The Connection:** Linked via `record_date` as a Foreign Key, ensuring that the time-series integrity is never broken during mining.


### 2. Python & SQL Synergy

* **Python:** Used for the **ETL (Extract, Transform, Load)** phase, cleaning the CPCB (Central Pollution Control Board) datasets, handling null values, and generating the toxicity-health composite scores.
* **Advanced SQL:** Deployed for the **Mining** phase using Window Functions (`LEAD`, `LAG`) and Common Table Expressions (CTEs) to calculate complex temporal correlations.

---

## 🔍 Research Findings

### 🧬 Finding 1: The "120-Hour Echo" (Lag Effect)

Through lead-lag cross-correlation, I identified that the surge in respiratory distress does not happen the day the smog hits. Instead, it follows a **5-day delay**.

* **The Logic:** The human body’s inflammatory response to PM2.5 builds over time. By shifting the hospital data back by 120 hours using SQL `LEAD()`, the correlation coefficient peaked, providing a predictive window for hospital resource management.

### 🗓️ Finding 2: The "Sunday Paradox"

Conventional wisdom suggests pollution drops when offices close. My mining of the Kolkata dataset revealed the opposite: **Sunday is the most toxic day of the week** (Avg PM2.5: 58.47 µg/m³).

* **The Insight:** This suggests that localized pollution in Kolkata is driven more by weekend leisure mobility and localized combustion than by the formal industrial workweek.

### 🦠 Finding 3: The Viral Outbreak Isolation (Anomaly Detection)

In February/March 2023, the data showed a massive spike in patients that the air quality could not explain.

* **The Discovery:** I built an anomaly detection query to filter out "Biological Surges." The model correctly flagged the **West Bengal Adenovirus outbreak**, proving the engine's ability to distinguish between chemical environmental hazards and biological viral threats.

---

## 📂 Repository Structure

```plaintext
├── Data/               # Processed Datasets (CPCB/HMIS-aligned)
├── NOTEBOOK AND VISUALIZATIONS/          # Python ETL, Time-Series Visualizations, Star Schema DDL , High-resolution charts of the Sunday Paradox & Lag Echo
├── SQL_Script/        # Setting up a data warehouse and Complex Mining Queries
└── README.md           # Project Documentation

```

---

## 🏁 Conclusion: The Impact of the Echo
"The 120-Hour Echo" transcends basic data visualization by providing a temporal roadmap for urban health intervention. By proving that a 5-day lead time exists between environmental triggers and medical surges, this project demonstrates how Data Engineering can be a proactive tool in public health. Whether it is predicting the Sunday Paradox or isolating viral anomalies, the integration of SQL and Python allows us to listen to the city’s breath and act before the crisis peaks.

---
## About Me
I am ABHILASHA DAS. An Msc Data Science 1st Year student from St. Xavier's College (Autonomous), Kolkata. An Aspiring Data Scientist. Currently a Data Storyteller and this is my first project on data warehousing using the methods of Data Engineering.


---

