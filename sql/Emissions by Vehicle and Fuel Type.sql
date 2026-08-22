SELECT 
    vehicle_type,
    fuel_type,
    COUNT(shipment_id) AS trip_count,
    ROUND(SUM(total_emissions_kg_co2), 2) AS total_emissions_kg,
    ROUND(SUM(total_emissions_kg_co2) / NULLIF(SUM(distance_km), 0), 3) AS avg_emission_kg_per_km
FROM v_shipment_emissions
GROUP BY vehicle_type, fuel_type
ORDER BY total_emissions_kg DESC;