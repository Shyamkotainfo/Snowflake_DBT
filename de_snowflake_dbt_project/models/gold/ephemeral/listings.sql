{{ config(materialized="ephemeral") }}


with
    listings as (
        select
            listing_id,
            property_type,
            city,
            country,
            price_per_night_tag,
            host_created_at as listing_created_at
        from {{ ref("obt") }}
    )
select *
from listings
