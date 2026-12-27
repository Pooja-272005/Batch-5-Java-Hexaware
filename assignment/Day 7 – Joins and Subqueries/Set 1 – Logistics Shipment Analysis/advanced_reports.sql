-- Task 1
-- 1. Find shipments delayed by more than two days with carrier names.

SELECT
    c.carrier_id,
    c.carrier_name,
    s.shipment_id,
    DATEDIFF(s.actual_delivery_date,
             s.expected_delivery_date) AS delay_days
FROM Carriers c
JOIN Shipments s
ON c.carrier_id = s.carrier_id
WHERE DATEDIFF(s.actual_delivery_date,
               s.expected_delivery_date) > 2;


-- 2. Find hubs that have no outbound shipments.

SELECT
    h.hub_id,
    h.hub_name
FROM Hubs h
LEFT JOIN Shipments s
ON h.hub_id = s.origin_hub_id
WHERE s.shipment_id IS NULL;


-- 3. Display all employees along with their supervisor names.

SELECT
    e.employee_id,
    e.employee_name,
    s.employee_name AS supervisor_name
FROM Employees e
LEFT JOIN Employees s
ON e.supervisor_id = s.employee_id;


-- 4. Find all shipments with their customer names.

SELECT
    s.shipment_id,
    c.customer_id,
    c.customer_name
FROM Customers c
JOIN Shipments s
ON c.customer_id = s.customer_id;


-- 5. Display all shipments with their origin hub and destination hub names.

SELECT
    s.shipment_id,
    o.hub_name AS origin_hub,
    d.hub_name AS destination_hub
FROM Shipments s
JOIN Hubs o
ON s.origin_hub_id = o.hub_id
JOIN Hubs d
ON s.destination_hub_id = d.hub_id;


-- 6. Find customers who have never made any shipments.

SELECT
    c.customer_id,
    c.customer_name
FROM Customers c
LEFT JOIN Shipments s
ON c.customer_id = s.customer_id
WHERE s.shipment_id IS NULL;


-- 7. Display all carriers and the shipments handled by each carrier,
-- including carriers with no shipments.

SELECT
    c.carrier_id,
    c.carrier_name,
    s.shipment_id
FROM Carriers c
LEFT JOIN Shipments s
ON c.carrier_id = s.carrier_id;


-- 8. Find employees who are not assigned to any shipments.

SELECT
    e.employee_id,
    e.employee_name
FROM Employees e
LEFT JOIN Shipments s
ON e.employee_id = s.employee_id
WHERE s.shipment_id IS NULL;


-- 9. Display all hubs and the number of shipments originating
-- from each hub, including hubs with zero outbound shipments.

SELECT
    h.hub_id,
    h.hub_name,
    COUNT(s.shipment_id) AS total_shipments
FROM Hubs h
LEFT JOIN Shipments s
ON h.hub_id = s.origin_hub_id
GROUP BY h.hub_id, h.hub_name;


-- 10. Find shipments along with their customer names,
-- carrier names and employee names.

SELECT
    s.shipment_id,
    c.customer_name,
    cr.carrier_name,
    e.employee_name
FROM Shipments s
JOIN Customers c
ON s.customer_id = c.customer_id
JOIN Carriers cr
ON s.carrier_id = cr.carrier_id
JOIN Employees e
ON s.employee_id = e.employee_id;




-- task 2: 


-- 1. find customers who have made shipments using in

select customer_id, customer_name
from customers
where customer_id in (
    select customer_id
    from shipments
);


-- 2. find customers who have made shipments using exists

select c.customer_id, c.customer_name
from customers c
where exists (
    select 1
    from shipments s
    where s.customer_id = c.customer_id
);


-- 3. find shipments whose cost is greater than any shipment cost from hub 1

select shipment_id, shipping_cost
from shipments
where shipping_cost > any (
    select shipping_cost
    from shipments
    where origin_hub_id = 1
);


-- 4. find shipments whose cost is greater than all shipment costs from hub 1

select shipment_id, shipping_cost
from shipments
where shipping_cost > all (
    select shipping_cost
    from shipments
    where origin_hub_id = 1
);


-- 5. find customers who have shipped to every hub

select c.customer_id, c.customer_name
from customers c
where not exists (
    select 1
    from hubs h
    where not exists (
        select 1
        from shipments s
        where s.customer_id = c.customer_id
        and s.destination_hub_id = h.hub_id
    )
);


-- 6. find carriers whose average delay is above the overall average delay

select carrier_id,
avg(datediff(actual_delivery_date, expected_delivery_date)) as avg_delay
from shipments
where actual_delivery_date is not null
group by carrier_id
having avg(datediff(actual_delivery_date, expected_delivery_date)) >
(
    select avg(datediff(actual_delivery_date, expected_delivery_date))
    from shipments
    where actual_delivery_date is not null
);


-- task 3: subquery vs join


-- 1. find customers who have made shipments using subquery

select customer_id, customer_name
from customers
where customer_id in (
    select customer_id
    from shipments
);


-- 1. find customers who have made shipments using join

select distinct c.customer_id, c.customer_name
from customers c
join shipments s
on c.customer_id = s.customer_id;


-- 2. find carriers who have handled shipments using subquery

select carrier_id, carrier_name
from carriers
where carrier_id in (
    select carrier_id
    from shipments
);


-- 2. find carriers who have handled shipments using join

select distinct c.carrier_id, c.carrier_name
from carriers c
join shipments s
on c.carrier_id = s.carrier_id;


-- 3. compare subquery and join performance

explain
select customer_id, customer_name
from customers
where customer_id in (
    select customer_id
    from shipments
);


explain
select distinct c.customer_id, c.customer_name
from customers c
join shipments s
on c.customer_id = s.customer_id;

-- task 4: second highest shipping cost per hub

select h.hub_id, h.hub_name, s.shipping_cost
from shipments s
join hubs h on s.origin_hub_id = h.hub_id
where 1 = (
    select count(distinct s2.shipping_cost)
    from shipments s2
    where s2.origin_hub_id = s.origin_hub_id
    and s2.shipping_cost > s.shipping_cost
);


