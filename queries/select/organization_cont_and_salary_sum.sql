select sum(c.amount * c.rate), count(c.organization_id)
from calculation_table c
         join organization o on c.organization_id = o.id
         join employee e on c.employee_id = e.id
where c.date = '2025-07-01' and c.calculated_type = 'SALARY'
group by e.pinfl

