with source as (
    select * from {{ ref('drugs_side_effects_drugs_com') }}
),

renamed as (
    select
        DrugName as drug_name,
        Condition,
        SideEffects,
        Reviews,
        Rating,
        UsefulCount,
        "Dosage",
        "Age",
        "Sex"
    from source
)

select * from renamed;
