with source as (
    select * from {{ ref('saleshourly') }}
),

renamed as (
    select
        datum as timestamp,
        year,
        month,
        hour,
        "M01AB",
        "M01AE",
        "N02BA",
        "N02BE",
        "N05B",
        "N05C",
        "R03",
        "R06"
    from source
)

select * from renamed;
