{{ config(materialized="incremental") }}


select *
from {{ source("public", "hosts") }}

{% if is_incremental() %}
    where created_at > (select coalesce(max(created_at), '2000-01-01') from {{ this }})
{% endif %}
