CREATE VIEW v_route_summary AS
SELECT 
    Origin_City, 
    Destination_City, 
    COUNT(Shipment_ID) AS Total_Shipments, 
    SUM(Distance_km) AS Total_Distance_km,
    SUM(CASE WHEN Fuel_Type = 'Diesel' THEN Fuel_Consumed_Liters * 2.68 WHEN Fuel_Type = 'CNG' THEN Fuel_Consumed_Liters * 2.66 ELSE 0 END) AS Route_Emissions_kg
FROM shipments
GROUP BY Origin_City, Destination_City;