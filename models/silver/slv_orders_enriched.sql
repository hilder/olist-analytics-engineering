with orders as (
    select * from {{ ref('brz_orders') }}
),

items as (
    select
        order_id,
        count(*)                as total_items,
        sum(price)              as total_price,
        sum(freight_value)      as total_freight
    from {{ ref('brz_order_items') }}
    group by order_id
),

payments as (
    select
        order_id,
        sum(payment_value)      as total_payment,
        count(distinct payment_type) as payment_methods
    from {{ ref('brz_payments') }}
    group by order_id
),

customers as (
    select * from {{ ref('brz_customers') }}
)

select
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_at,
    o.order_approved_at,
    o.delivered_customer_at,
    o.estimated_delivery_at,

    -- métricas de entrega
    case
        when o.delivered_customer_at <= o.estimated_delivery_at then true
        else false
    end as delivered_on_time,

    date_diff('day', o.order_purchase_at, o.delivered_customer_at) as delivery_days,
    date_diff('day', o.order_purchase_at, o.order_approved_at)     as approval_days,

    -- valores
    i.total_items,
    i.total_price,
    i.total_freight,
    p.total_payment,
    p.payment_methods,

    -- cliente
    c.customer_state,
    c.customer_city

from orders o
left join items    i on o.order_id = i.order_id
left join payments p on o.order_id = p.order_id
left join customers c on o.customer_id = c.customer_id