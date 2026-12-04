select category_code, avg(menu_price) 
from (select category_code, menu_price from tbl_menu where menu_name like "%미역%") as sub
group by category_code;

-- # 출력된 결과는 테이블이 아니라 집합

select menu_name as 메뉴명, menu_price as "메뉴 가격", menu_price * 0.1 부가세, menu_price * 1.1 as 정가
from tbl_menu
where menu_price * 1.1 >= 7000;

select menu_name as 메뉴명, concat(menu_price, "원") as "메뉴 가격(원)"
from tbl_menu
where menu_price < 10000;

-- # DISTINCT를 통해 컬럼 값에서 중복 제거
select distinct category_code, menu_name as 메뉴명, concat(menu_price, '원') as "메뉴 가격(원)"
from tbl_menu