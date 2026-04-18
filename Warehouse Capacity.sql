-- remaning capacity of each warehouse
select *,round((total_quantity_in_stock/warehousePctCap)*100,0) as total_space, round((total_quantity_in_stock/warehousePctCap)*100,0)-total_quantity_in_stock as remaining_capacity
from
(select w.warehouseCode,w.warehouseName,warehousePctCap,sum(quantityInStock) as total_quantity_in_stock
from products p
join warehouses w
on p.warehouseCode=w.warehouseCode
group by w.warehouseCode) x
;