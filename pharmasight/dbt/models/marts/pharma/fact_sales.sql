with source as (
    select
        sales_date,
        year,
        month,
        weekday_name,
        m.*
    from {{ ref('stg_salesdaily') }} as s
    unpivot (
        units_sold for drug_code in ("M01AB", "M01AE", "N02BA", "N02BE", "N05B", "N05C", "R03", "R06")
    ) as m
)

select * from source;
