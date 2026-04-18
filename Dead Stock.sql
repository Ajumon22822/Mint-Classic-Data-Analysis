-- dead stock
select productCode,productname,productLine,quantityInStock,warehouseCode,buyprice
from products
where productCode not in (select productCode from orderdetails);