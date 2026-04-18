-- What percentage of our total order were delivered on time
with cte as
(
select *,
(case when Hours_required_to_ship = 24 then 1 else 0 end) as successfully_delivered
from
(select ordernumber,orderdate,shippeddate,datediff(shippedDate,orderdate)*24 as Hours_required_to_ship
from orders
where status = 'shipped'
) x
)
select concat(round(sum(successfully_delivered)/count(ordernumber)*100,2),'%') as successfully_delivered_order_in_24hrs
from cte
;