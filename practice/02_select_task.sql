select emp_id, emp_name, phone, hire_date, ent_yn
from employee
where ent_yn = 'N' and phone like '%2'
order by hire_date desc limit 3;

select e.emp_name, j.job_name, e.salary, e.emp_id, e.email, e.phone, e.hire_date
from employee e inner join job j on e.job_code = j.job_code
where job_name = '대리' and ent_yn = 'N'
order by salary desc;