-- Аггрегированная статистика по часам
-- Используется для анализа пиковых времен

{{ config( materialized='table' ) }}


SELECT
    toHour(pickup_datetime) as pickup_hour,
    count(*) as total_trips,
    round(avg(total_amount), 2) as avg_fare, 
    round(avg(trip_distance), 2) as avg_distance, 
    round(avg(tip_amount), 2) as avg_tip, 
    round(sum(total_amount), 2) as total_revenue, 
    round(avg(passenger_count), 2) as avg_passengers

FROM {{ ref('stg_taxi_trips') }}

GROUP BY pickup_hour
ORDER BY pickup_hour