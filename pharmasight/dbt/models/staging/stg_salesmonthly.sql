with source as (
    select * from {{ ref('salesmonthly') }}
),

renamed as (
    select
        datum as month_start_date,
        year,
        month,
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
