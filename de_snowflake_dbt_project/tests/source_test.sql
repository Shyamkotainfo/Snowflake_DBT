select 1 from {{ source("staging", "bookings") }} where booking_anmount < 200
