

-- *********************************************
-- query to categrize the price -- will not used the final query
select max(p.Price) as 'Max' from products as p 

select min(p.Price) as 'Min'  from products as p

select avg(p.Price) as 'avg' from products as p



-- *********************************************
-- Final Query

select 
ProductID, ProductName, Price,
case 

when Price < 50 then 'Low'
when Price between 50 and 200 then 'Medium'
else 'High'
end as 'PriceCategory' -- usefull if wanna know how much a company sell of a certain category
from dbo.products