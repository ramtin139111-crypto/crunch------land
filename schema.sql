create table admins(user_id uuid primary key references auth.users on delete cascade);
alter table admins enable row level security;
create function is_admin() returns boolean language sql security definer stable set search_path=public
as $$select exists(select 1 from admins where user_id=auth.uid())$$;
create table products(
 id bigint generated always as identity primary key,
 category text not null check(category in('snacks','drinks')),
 name_fa text not null, name_en text, desc_fa text, desc_en text,
 name_key text, desc_key text,
 price integer check(price>=0), image_url text,
 available boolean not null default true, sort int not null default 0);
alter table products enable row level security;
create policy read_menu on products for select using(available or is_admin());
create policy admin_write on products for all to authenticated using(is_admin()) with check(is_admin());
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types)
values('products','products',true,2097152,'{image/webp,image/jpeg,image/png}');
create policy admin_files on storage.objects for all to authenticated
using(bucket_id='products' and is_admin()) with check(bucket_id='products' and is_admin());
insert into products(category,name_fa,name_en,desc_fa,desc_en,name_key,desc_key,sort) values
('snacks','اسنک ژامبون گوشت','Beef ham snack','ژامبون گوشت ۹۰ درصد','Beef ham, 90%','n_hb','d_h1',0),
('snacks','اسنک ژامبون تنوری گوشت','Oven-baked beef ham snack','ژامبون تنوری گوشت ۹۰ درصد','Oven-baked beef ham, 90%','n_hob','d_h2',1),
('snacks','اسنک ژامبون تنوری مرغ','Oven-baked chicken ham snack','ژامبون تنوری مرغ ۹۰ درصد','Oven-baked chicken ham, 90%','n_hoc','d_h3',2),
('snacks','اسنک ژامبون بوقلمون','Turkey ham snack','ژامبون بوقلمون ۹۰ درصد','Turkey ham, 90%','n_ht','d_h4',3),
('snacks','اسنک ذرت و قارچ','Corn & mushroom snack','اسنک مخصوص ذرت و قارچ (برای وجترین‌ها، گیاه‌خوارها و ورزشکاران)','Special corn and mushroom snack (for vegetarians and athletes)','n_mush','d_mush',4),
('snacks','سیب‌زمینی سرخ‌کرده','French fries','تازه و ترد، بدون هیچ روغنی (ریختن روغن با میل شخصی)','Fresh, crispy fries with no added oil (add oil to taste)','n_fries','d_fries',5),
('snacks','ذرت مکزیکی کوچک','Mexican corn – small','با قارچ‌های تازه و سس مخصوص و ذرت باکیفیت اوکراینی','Mexican corn with fresh mushrooms, special sauce and premium Ukrainian corn','n_cs','d_corn',6),
('snacks','ذرت مکزیکی متوسط','Mexican corn – medium','با قارچ‌های تازه و سس مخصوص و ذرت باکیفیت اوکراینی','Mexican corn with fresh mushrooms, special sauce and premium Ukrainian corn','n_cm','d_corn',7),
('snacks','ذرت مکزیکی بزرگ','Mexican corn – large','با قارچ‌های تازه و سس مخصوص و ذرت باکیفیت اوکراینی','Mexican corn with fresh mushrooms, special sauce and premium Ukrainian corn','n_cl','d_corn',8),
('drinks','آب معدنی','Mineral water','خنک','Chilled','n_water','d_cold',0),
('drinks','لیموناد','Lemonade','خنک و تگری','Chilled with ice','n_lemonade','d_cold2',1),
('drinks','نوشابه مشکی','Coca-Cola','کوکاکولا','','n_cola','d_cola',2),
('drinks','نوشابه نارنجی','Fanta','فانتا','','n_fanta','d_fanta',3),
('drinks','اف اس لیمویی','FS Lemon',null,null,'n_fs1',null,4),
('drinks','اف اس کلاسیک','FS Classic',null,null,'n_fs2',null,5);
grant select on products to anon, authenticated;
grant insert, update, delete on products to authenticated;
grant execute on function is_admin() to anon, authenticated;
