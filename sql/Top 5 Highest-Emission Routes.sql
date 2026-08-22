SELECT 
    route,
    COUNT(shipment_id) AS total_shipments,
    ROUND(SUM(distance_km), 2) AS total_distance_km,
    ROUND(SUM(fuel_consumed_liters), 2) AS total_fuel_liters,
    ROUND(SUM(total_emissions_kg_co2), 2) AS total_route_emissions_kg
FROM v_shipment_emissions
GROUP BY route
ORDER BY total_route_emissions_kg DESC
LIMIT 5;