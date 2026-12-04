select menu_name, menu_price
from tbl_menu
where menu_price < 10000;

select menu_code, menu_name, menu_price
from tbl_menu
where menu_price >= 13000
order by menu_price desc;

select category_code, menu_name, menu_price
from tbl_menu
where category_code - 10
order by menu_name asc;

select menu_name, menu_price, category_code
from tbl_menu
where menu_price BETWEEN 10000 and 20000
-- menu_price >= 10000 and menu_price <= 20000
order by menu_price desc;

select menu_name, category_code
from tbl_menu
where category_code not in (4,6,10) 
order by category_code asc;

-- 메뉴명에 마늘이 포함되어 있는 메뉴명 조회
select menu_name from tbl_menu
where menu_name like '%마늘%';

-- 메뉴명이 5글자인 메뉴명 조회
select menu_name from tbl_menu
where menu_name like '_____';

-- 메뉴명이 비어 있는 메뉴 가격 조회
select menu_price from tbl_menu
where menu_name is null;

/* 오라클 코드
select * from tbl_menu
order by menu_code desc
offset 4 rows fetch first 8 rows only;
*/

select * from tbl_menu
order by menu_code desc limit 4;

select * from tbl_menu
order by menu_code desc limit 4, 4;

select * from tbl_menu
order by menu_code desc limit 8, 4;