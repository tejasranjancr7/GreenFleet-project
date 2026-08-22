-- Create database
CREATE DATABASE IF NOT EXISTS greenfleet_db;
USE greenfleet_db;

-- Create shipments table
DROP TABLE IF EXISTS shipments;
CREATE TABLE shipments (
    shipment_id VARCHAR(20) PRIMARY KEY,
    origin_city VARCHAR(50) NOT NULL,
    destination_city VARCHAR(50) NOT NULL,
    distance_km DECIMAL(10, 2) NOT NULL,
    vehicle_type VARCHAR(50) NOT NULL,
    fuel_type VARCHAR(20) NOT NULL,
    fuel_consumed_liters DECIMAL(10, 2) NOT NULL
);
