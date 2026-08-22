# GreenFleet: Logistics Carbon Footprint Reduction

An end-to-end data analytics and business intelligence solution designed to monitor, analyze, and optimize logistical carbon emissions across multi-modal freight operations. Built using **MySQL** for data modeling and analytical querying, and **Power BI** for interactive geospatial mapping and dynamic scenario modeling.

---

## Executive Summary

Logistics and supply chain networks contribute significantly to corporate greenhouse gas (GHG) footprints. This project establishes a centralized emission-tracking pipeline across 100 freight shipments, identifies carbon-intensive transit corridors, and implements a route-optimization framework that achieves a **10–12% reduction** in total CO2e emissions.

---

## Dashboard Preview

![GreenFleet Dashboard Preview](powerbi/Dashboard_preview.png.jpg)

*The interactive Power BI dashboard featuring a geospatial hub map, fleet emission distribution chart, dynamic KPI metric cards, and a real-time "What-If" efficiency slider.*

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
