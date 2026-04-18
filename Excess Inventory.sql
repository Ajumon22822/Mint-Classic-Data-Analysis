-- Top 20 goods with excess stock and its cost of goods stored,cogs,revenue,profit
with cte as
(select distinct p.productCode,quantityInStock,sum(quantityOrdered) as sale,buyPrice,avg(priceEach) as average_sale_value,
quantityInStock*buyPrice as cost_of_goods_stored,sum(quantityOrdered)*buyPrice as COGS,sum(quantityOrdered)*avg(priceEach) as Revenue,
warehouseCode,productLine,productName
from products p
join orderdetails od
on p.productCode=od.productCode
join orders o
on o.orderNumber=od.orderNumber
where status != 'cancelled'
group by p.productCode
order by quantityInStock desc
limit 20)

select Productcode, ProductName,ProductLine,warehousecode,Quantityinstock,sale as total_sold,cost_of_goods_stored,Cogs,Revenue,
Revenue-COGS as Profit
from cte
;