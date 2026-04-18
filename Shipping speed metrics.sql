-- Average time to ship the products by product line from which warehouse and running total
with cte as
(
select distinct productLine,warehouseCode,avg(datediff(shippeddate,orderdate)*24) as avg_shipping_time
from products p
join orderdetails od
on od.productCode=p.productCode
join orders o
on o.orderNumber=od.orderNumber
where status ='shipped' or status = 'resolved'
group by productLine,warehouseCode
order by warehouseCode
)
select *,sum(avg_shipping_time) over(partition by warehousecode order by avg_shipping_time) as Running_Total
from cte
;