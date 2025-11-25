with source as (
    select * from {{ ref('salesdaily') }}
),

renamed as (
    select
        datum as sales_date,
        year,
        month,
        hour,
        weekday as weekday_name,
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
