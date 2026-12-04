select category_code, category_name from tbl_category
where category_code is not null
order by category_name desc;

select menu_name, menu_price from tbl_menu
where menu_name like '%밥%' and menu_price between 20000 and 30000;

select * from tbl_menu
where menu_price < 10000 or menu_name like '%김치%'
order by menu_price asc, menu_name desc;

select * from tbl_menu
where category_code not in (8, 9, 10);