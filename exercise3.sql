/* JOIN exercise
   Workbook: 7a Page No: 83 Exercise: 3
*/


select productID, ProductName, UnitPrice, Categories.CategoryName from products INNER JOIN categories ON products.categoryID 
= categories.categoryID ORDER BY Categories.CategoryName, ProductName;


select productID, ProductName, UnitPrice, Suppliers.Companyname from products INNER JOIN Suppliers ON products.supplierID 
= suppliers.supplierID WHERE unitprice > 75 ORDER BY ProductName;




select productID, ProductName, UnitPrice, Categories.CategoryName, Suppliers.Companyname As supplierName from products INNER JOIN Suppliers ON products.supplierID 
= suppliers.supplierID INNER JOIN categories ON products.categoryID 
= categories.categoryID Order By ProductName;


select ProductName, UnitPrice As maxPrice ,Categories.CategoryName from Products INNER JOIN Categories ON Products.CategoryID = 
categories.categoryID WHERE Products.UnitPrice = ( Select max(UnitPrice) from Products WHERE Products.CategoryID = categories.categoryID );
select OrderId, ShipVia, ShipName, ShipAddress, ShipCity, ShipRegion, ShipPostalCode, ShipCountry, Shippers.CompanyName As ShippingCompanyName from orders
inner join shippers on orders.ShipVia = shippers.shipperID WHERE ShipCountry = 'Germany'; 


select Orders.OrderId, OrderDate, ShipName, ShipAddress, ShipCity, ShipRegion, ShipPostalCode, ShipCountry from orders
inner join `order Details` ON Orders.OrderId = `Order Details`.OrderID inner join products ON `order Details`.productID = Products.productID
WHERE products.productName = 'Sasquatch Ale';