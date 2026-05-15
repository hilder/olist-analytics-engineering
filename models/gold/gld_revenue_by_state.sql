select
    customer_state                          as state,
    count(distinct order_id)                as total_orders,
    round(sum(total_payment), 2)            as total_revenue,
    round(avg(total_payment), 2)            as avg_order_value,
    round(avg(delivery_days), 1)            as avg_delivery_days,
    round(
        100.0 * sum(case when delivered_on_time then 1 else 0 end)
        / nullif(count(*), 0)
    , 2)                                    as on_time_rate_pct
from {{ ref('slv_orders_enriched') }}
where order_status = 'delivered'
group by customer_state
order by total_revenue desc