-- Total units sold per drug category across all years

with sales as (
    select *
    from {{ ref('fact_sales') }}
)

select
    drug_code,
    sum(units_sold) as total_units_sold
from sales
group by 1
order by total_units_sold desc;
