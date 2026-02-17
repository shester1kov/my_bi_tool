-- KPI метрики для отображения в виде карточек

{{ config( materialized='table' ) }}


SELECT
    count(*) as total_trips,
    round(sum(total_amount), 2) as total_revenue,
    round(avg(total_amount), 2) as avg_fare,
    round(avg(trip_distance), 2) as avg_distance,
    round(avg(tip_amount), 2) as avg_tip,
    
    round(avg(dateDiff('second', pickup_datetime, dropoff_datetime) / 60.0), 1) as avg_duration_minutes,
    
    round(avg(passenger_count), 2) as avg_passengers,
    
    round(avg(tip_amount / nullif(total_amount, 0)) * 100, 2) as avg_tip_percentage,
    
    round(countIf(payment_type = 1) / count(*) * 100, 1) as credit_card_pct,
    round(countIf(payment_type = 2) / count(*) * 100, 1) as cash_pct,
    
    min(pickup_datetime) as data_start,
    max(pickup_datetime) as data_end
    
FROM {{ ref('stg_taxi_trips') }}