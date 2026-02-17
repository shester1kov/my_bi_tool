-- Топ популярных маршрутов

{{ config( materialized='table' )}}


SELECT
    pickup_location_id,
    dropoff_location_id,
    count(*) as trip_count,
    round(avg(total_amount), 2) as avg_fare,
    round(avg(trip_distance), 2) as avg_distance,
    round(avg(
        dateDiff('second', pickup_datetime, dropoff_datetime) / 60.0
    ), 1) as avg_duration_minutes

FROM {{ ref('stg_taxi_trips') }}

GROUP BY
    pickup_location_id,
    dropoff_location_id

HAVING trip_count >= 100

ORDER BY trip_count DESC
LIMIT 100