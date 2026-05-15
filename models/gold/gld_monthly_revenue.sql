select
    date_trunc('month', order_purchase_at)  as month,
    customer_state                          as state,
    count(distinct order_id)                as total_orders,
    round(sum(total_payment), 2)            as total_revenue,
    round(avg(total_items), 1)              as avg_items_per_order,
    round(avg(delivery_days), 1)            as avg_delivery_days
from {{ ref('slv_orders_enriched') }}
where order_status = 'delivered'
group by 1, 2
order by 1 desc, 3 desc