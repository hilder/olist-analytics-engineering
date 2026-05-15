select
    seller_id,
    seller_state,
    seller_city,
    total_orders,
    total_revenue,
    avg_ticket,
    on_time_delivery_rate,
    -- classificação de performance
    case
        when on_time_delivery_rate >= 90 and total_revenue >= 10000 then 'platinum'
        when on_time_delivery_rate >= 80 and total_revenue >= 5000  then 'gold'
        when on_time_delivery_rate >= 70                            then 'silver'
        else 'at_risk'
    end as seller_tier
from {{ ref('slv_seller_performance') }}
where total_orders >= 5
order by total_revenue desc