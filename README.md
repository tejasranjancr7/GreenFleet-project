# GreenFleet: Logistics Carbon Footprint Reduction

An end-to-end data analytics and business intelligence solution designed to monitor, analyze, and optimize logistical carbon emissions across multi-modal freight operations. Built using **MySQL** for data modeling and analytical querying, and **Power BI** for interactive geospatial mapping and dynamic scenario modeling.

---

## Executive Summary

Logistics and supply chain networks contribute significantly to corporate greenhouse gas (GHG) footprints. This project establishes a centralized emission-tracking pipeline across 100 freight shipments, identifies carbon-intensive transit corridors, and implements a route-optimization framework that achieves a **10–12% reduction** in total CO2e emissions.

---

## Key Features

* **Relational Data Modeling:** Normalized raw logistics data into a relational schema tracking origin, destination, vehicle class, fuel consumption, and distance.
* **Automated Emission Calculations:** Built dynamic SQL views applying standard GHG emission factors (Diesel: 2.68 kg CO2/L, CNG: 2.66 kg CO2/L, EV: 0.00 kg CO2/L).
* **Corridor & Fleet RCA:** Identified high-emission routes and evaluated emission intensity across vehicle categories.
* **Interactive What-If Simulation:** Designed a Power BI parameter tool allowing stakeholders to model custom efficiency targets (0–50%) and observe real-time carbon offsets.

---

## Tech Stack & Tools

* **Database Engine:** MySQL 8.0+
* **Data Processing & Analytics:** SQL (Common Table Expressions, Window Functions, Views)
* **Visualization & BI:** Microsoft Power BI Desktop (DAX, Geospatial Visuals, What-If Parameters)
* **Dataset:** 100 multi-city freight shipment records across major Indian logistics hubs.

---

## Project Architecture & Workflow

```text
[ Raw Logistics Data ] 
          │
          ▼
[ MySQL Database (greenfleet_db) ]
   ├── Table: shipments
   ├── View: v_shipment_emissions (Row-level CO2e conversion)
   └── View: v_route_summary (Corridor aggregations)
          │
          ▼ (MySQL Connector / DirectQuery / Import)
[ Power BI Dashboard ]
   ├── Geospatial Bubble Map (Hub-level emission hotspots)
   ├── Fleet Breakdown Chart (Vehicle type & fuel source)
   ├── What-If Parameter Slicer (Efficiency target modeling)
   └── Dynamic KPI Cards (Baseline, Optimized, Total Saved CO2e)

```

---

## SQL Analytics & Core Queries

### 1. Dynamic Emission Calculation View

```sql
CREATE OR REPLACE VIEW v_shipment_emissions AS
SELECT 
    shipment_id,
    origin_city,
    destination_city,
    CONCAT(origin_city, ' -> ', destination_city) AS route,
    distance_km,
    vehicle_type,
    fuel_type,
    fuel_consumed_liters,
    ROUND(
        CASE 
            WHEN fuel_type = 'Diesel' THEN fuel_consumed_liters * 2.68
            WHEN fuel_type = 'CNG' THEN fuel_consumed_liters * 2.66
            WHEN fuel_type = 'EV' THEN 0.0
            ELSE 0.0 
        END, 2
    ) AS total_emissions_kg_co2
FROM shipments;

```

### 2. High-Emission Route Identification

```sql
SELECT 
    route,
    COUNT(shipment_id) AS total_shipments,
    ROUND(SUM(distance_km), 2) AS total_distance_km,
    ROUND(SUM(total_emissions_kg_co2), 2) AS total_route_emissions_kg
FROM v_shipment_emissions
GROUP BY route
ORDER BY total_route_emissions_kg DESC
LIMIT 5;

```

### 3. Route Optimization Simulation (Targeting Top Quartile)

```sql
WITH ranked_shipments AS (
    SELECT 
        total_emissions_kg_co2,
        NTILE(4) OVER (ORDER BY total_emissions_kg_co2 DESC) AS quartile
    FROM v_shipment_emissions
)
SELECT 
    ROUND(SUM(total_emissions_kg_co2), 2) AS baseline_emissions_kg,
    ROUND(SUM(CASE WHEN quartile = 1 THEN total_emissions_kg_co2 * 0.80 ELSE total_emissions_kg_co2 END), 2) AS optimized_emissions_kg,
    ROUND((1 - SUM(CASE WHEN quartile = 1 THEN total_emissions_kg_co2 * 0.80 ELSE total_emissions_kg_co2 END) / SUM(total_emissions_kg_co2)) * 100, 2) AS pct_reduction
FROM ranked_shipments;

```

---

## Power BI DAX Measures

* **Optimized Emissions (kg):**
```dax
Optimized_Emissions_kg = SUM('greenfleet_db v_shipment_emissions'[total_emissions_kg_co2]) * (1 - 'Efficiency Target'[Efficiency Target Value])

```


* **Total CO2e Saved (kg):**
```dax
Total_CO2_Saved_kg = SUM('greenfleet_db v_shipment_emissions'[total_emissions_kg_co2]) - [Optimized_Emissions_kg]

```



---

## Key Results & Business Impact

| Metric | Baseline | Optimized (12% Target) | Absolute Impact |
| --- | --- | --- | --- |
| **Total Carbon Footprint** | **29,113.56 kg CO2e** | **25,619.93 kg CO2e** | **-3,493.63 kg CO2e** |
| **Primary Emission Bottleneck** | Mumbai $\rightarrow$ Durgapur | Targeted for EV/Route Shift | 2,554.00 kg CO2e isolated |
| **Top Contributing Fleet Segment** | Heavy Trucks (Diesel) | Fleet re-allocation priority | ~75% of overall emissions |

---

## Setup & Reproduction Instructions

1. **Database Setup:**
* Install MySQL Server and Workbench.
* Execute schema and view definition scripts from `/sql/schema_and_views.sql`.
* Import `shipments_data.csv` into the `shipments` table.


2. **Power BI Setup:**
* Ensure `MySQL Connector/NET` is installed.
* Open Power BI Desktop, connect to `localhost:3306` database `greenfleet_db`.
* Load `v_shipment_emissions` and `v_route_summary`.
* Open `GreenFleet_Analytics.pbix` to view the pre-built interactive dashboard.



---
