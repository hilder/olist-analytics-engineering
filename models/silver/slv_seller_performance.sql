with items as (
    select * from {{ ref('brz_order_items') }}
),

orders as (
    select
        order_id,
        order_status,
        delivered_customer_at,
        estimated_delivery_at,
        case
            when delivered_customer_at <= estimated_delivery_at then true
            else false
        end as delivered_on_time
    from {{ ref('brz_orders') }}
),

sellers as (
    select * from {{ ref('brz_sellers') }}
)

select
    i.seller_id,
    s.seller_state,
    s.seller_city,

    count(distinct i.order_id)          as total_orders,
    count(distinct i.product_id)        as total_products,
    round(sum(i.price), 2)              as total_revenue,
    round(avg(i.price), 2)              as avg_ticket,
    round(sum(i.freight_value), 2)      as total_freight,

    -- taxa de entrega no prazo
    round(
        100.0 * sum(case when o.delivered_on_time then 1 else 0 end)
        / nullif(count(*), 0),
    2) as on_time_delivery_rate

from items i
left join orders  o on i.order_id  = o.order_id
left join sellers s on i.seller_id = s.seller_id
where o.order_status = 'delivered'
group by i.seller_id, s.seller_state, s.seller_city