select avg(c.amount) avg_amount, e.first_name || ' ' || e.last_name fullname, o.name org_name
from calculation_table c
         join employee e on c.employee_id = e.id
         join organization o on c.organization_id  =  o.id
where c.organization_id in(select o.id
                           from organization o
                           where o.parent_id = (select id from organization where id = 2)) and c.calculated_type = 'SALARY' and
    c.date = '2025-08-01'
group by c.employee_id, c.organization_id, e.first_name, e.last_name, o.name;