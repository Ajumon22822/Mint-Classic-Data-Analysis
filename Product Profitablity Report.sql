-- Total Profit
with cte as
(select distinct productLine,sum(quantityOrdered) as total_quantity_ordered_by_productline,sum(priceEach*quantityOrdered) as total_revenue
from orderdetails od
join products p
on od.productCode=p.productCode
join orders o
on o.orderNumber=od.orderNumber
where status != 'cancelled'
group by productLine
order by total_quantity_ordered_by_productline desc
), cte1 as
(select distinct productLine,sum(cost_of_production) as Total_cost_to_produce
from
(select distinct productline,sum(quantityOrdered)*buyprice as Cost_of_production
from products p
join orderdetails od
on p.productCode=od.productCode
join orders o
on o.orderNumber=od.orderNumber
where status != 'cancelled'
group by productLine,buyprice
order by productLine) x
group by productLine)

select c.productline,total_quantity_ordered_by_productline as total_quantity,total_revenue,Total_cost_to_produce,total_revenue-Total_cost_to_produce as Total_profit
from cte c
join cte1 c1
on c.productline=c1.productline
;
