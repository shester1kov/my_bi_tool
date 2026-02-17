-- Аггрегированная статистика по дням
-- Используется для анализа трендов

{{ config( materialized='table' ) }}


SELECT
    toDate(pickup_datetime) as trip_date,
    count(*) as total_trips,
    round(avg(total_amount), 2) as avg_fare, 
    round(avg(trip_distance), 2) as avg_distance, 
    round(sum(total_amount), 2) as total_revenue, 
    round(avg(tip_amount / nullif(total_amount, 0) * 100), 2) as avg_tip_percentage, 
    countIf(payment_type = 1) as credit_card_trips,
    countIf(payment_type = 2) as cash_trips
FROM {{ ref('stg_taxi_trips') }}

GROUP BY trip_date
ORDER BY trip_date