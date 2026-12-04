select a.menu_name, a.category_code, b.category_name
from tbl_menu a right join tbl_category b
on a.category_code = b.category_code
where a.menu_price < 10000
order by a.menu_price asc;

select a.emp_id, a.emp_name, a.dept_code, b.dept_id, b.dept_title
from employee a left join department b on a.dept_code = b.dept_id