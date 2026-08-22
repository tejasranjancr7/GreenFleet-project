WITH route_summary AS (
    SELECT 
        shipment_id,
        route,
        vehicle_type,
        total_emissions_kg_co2,
        NTILE(4) OVER (ORDER BY total_emissions_kg_co2 DESC) AS emission_quartile
    FROM v_shipment_emissions
)
SELECT 
    ROUND(SUM(total_emissions_kg_co2), 2) AS baseline_total_emissions,
    ROUND(SUM(
        CASE 
            WHEN emission_quartile = 1 THEN total_emissions_kg_co2 * 0.88 -- 12% reduction on top quartile
            ELSE total_emissions_kg_co2 
        END
    ), 2) AS optimized_total_emissions,
    ROUND(
        (1 - (SUM(CASE WHEN emission_quartile = 1 THEN total_emissions_kg_co2 * 0.88 ELSE total_emissions_kg_co2 END) / SUM(total_emissions_kg_co2))) * 100, 
        2
    ) AS pct_emission_reduction
FROM route_summary;