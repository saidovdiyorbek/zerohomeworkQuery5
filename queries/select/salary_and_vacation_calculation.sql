select e.first_name || ' ' || e.last_name fullname,
       c.calculated_type,
       case
           when c.calculated_type = 'VACATION' then sum(c.amount)
           when c.calculated_type = 'SALARY' then sum(c.amount * c.rate)
           else 0.0

           end as amount
from calculation_table c
         join employee e on c.employee_id = e.id
where c.date = '2025-07-01' and c.calculated_type in ('SALARY', 'VACATION')
group by c.calculated_type, e.first_name, e.last_name;