-- ITR by Warehouse code
with COGS as
(
select distinct p.productCode,sum(quantityOrdered)*buyPrice as COGS,warehousecode
from products p
join orderdetails od
on p.productCode=od.productCode
join orders o
on o.orderNumber=od.orderNumber
where status != 'cancelled'
and p.productCode != 'S18_3233'
group by p.productCode
), ITR as
(
select productCode,(opening_stock+closing_stock)/2 as average_inventory
from
(select distinct p.productCode,sum(quantityordered) as Sales,quantityInStock as closing_stock, sum(quantityordered)+quantityInStock as opening_stock
from products p
join orderdetails od
on p.productCode=od.productCode
join orders o
on o.orderNumber=od.orderNumber
where status = 'cancelled'
group by p.productCode) x
),itr1 as
(
select warehousecode,sum(cogs) as COGS,sum(average_inventory) as Average_inventory
from cogs c
join itr i
on c.productcode=i.productcode
group by warehousecode
)
select warehousecode,(COGS/Average_inventory) as Inventory_turover_ratio,365/(COGS/Average_inventory) as ITR_DAYS
from itr1
;
