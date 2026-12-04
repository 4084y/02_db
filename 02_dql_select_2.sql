select category_code, concat(avg(menu_price), '원') as "메뉴 가격(원)"
from tbl_menu
group by category_code
order by category_code asc;

select emp_name, hire_date
from employee
order by hire_date asc;

select menu_name, category_code, menu_price
from tbl_menu
order by category_code asc, menu_price desc;