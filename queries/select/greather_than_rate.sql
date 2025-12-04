select e.first_name || ' ' || e.last_name fullname , sum(rate) rate
from calculation_table c
         join employee e on c.employee_id = e.id
where date = '' and rate > 0.0
group by e.pinfl, e.first_name, e.last_name