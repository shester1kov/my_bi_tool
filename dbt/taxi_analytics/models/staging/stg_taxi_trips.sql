-- Staging модель для сырых данных о поездках такси
-- Очищаем данные и приводим к единому формату

{{ config( materialized='view' ) }}


SELECT
    VendorID as vendor_id,

    tpep_pickup_datetime as pickup_datetime,
    tpep_dropoff_datetime as dropoff_datetime,

    passenger_count,
    trip_distance,
    PULocationID as pickup_location_id,
    DOLocationID as dropoff_location_id,

    fare_amount,
    extra,
    mta_tax,
    tip_amount,
    improvement_surcharge,
    total_amount,
    congestion_surcharge,
    airport_fee,

    RatecodeID as rate_code_id,
    store_and_fwd_flag,
    payment_type

FROM {{ source('raw', 'taxi_trips') }}

WHERE 1 = 1
    AND pickup_datetime IS NOT NULL
    AND dropoff_datetime IS NOT NULL
    AND trip_distance > 0
    AND total_amount > 0
    AND passenger_count > 0
    AND toYear(tpep_dropoff_datetime) >= 2023