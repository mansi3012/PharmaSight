with base as (
    select distinct
        drug_name,
        Condition,
        SideEffects
    from {{ ref('stg_side_effects') }}
)

select * from base;
