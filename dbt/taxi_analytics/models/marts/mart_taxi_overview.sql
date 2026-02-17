-- Основная витрина для дашборда такси
-- Содержит метрики для визуализации

{{ config( materialized='table' )}}


WITH trip_metrics AS ( 
    SELECT
        toDate(pickup_datetime) as trip_date,
        toHour(pickup_datetime) as trip_hour,
        toDayOfWeek(pickup_datetime) as day_of_week,  -- 1=Понедельник, 7=Воскресенье
        
        pickup_location_id,
        dropoff_location_id,
        
        total_amount,
        tip_amount,
        trip_distance,
        passenger_count,
        payment_type,
        
        dateDiff('second', pickup_datetime, dropoff_datetime) / 60.0 as duration_minutes,
        
        CASE 
            WHEN payment_type = 1 THEN 'Credit Card'
            WHEN payment_type = 2 THEN 'Cash'
            WHEN payment_type = 3 THEN 'No Charge'
            WHEN payment_type = 4 THEN 'Dispute'
            ELSE 'Unknown'
        END as payment_method,
        
        CASE
            WHEN trip_hour BETWEEN 6 AND 9 THEN 'Morning Rush'
            WHEN trip_hour BETWEEN 16 AND 19 THEN 'Evening Rush'
            WHEN trip_hour >= 22 OR trip_hour <= 5 THEN 'Night'
            ELSE 'Regular'
        END as time_period
        
    FROM {{ ref('stg_taxi_trips') }}
)
SELECT * FROM trip_metrics