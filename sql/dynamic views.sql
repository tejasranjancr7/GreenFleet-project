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

SELECT * FROM v_shipment_emissions;