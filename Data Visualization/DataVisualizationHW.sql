create database bibek_digital_contact_db;
use bibek_digital_contact_db;

create table digital_contact(
	customer_id int primary key auto_increment,
	customer_name varchar(30),
    phone_number char(10),
    email varchar(100),
    city varchar(50)
);
drop table digital_contact;
delimiter $$
create procedure save_customer(
	in name varchar(30),
	in number char(10),
    in mail varchar(100),
    in citys varchar(100)
)
begin
	insert into digital_contact ( customer_name, phone_number, email, city) values
    (name, number, mail, citys);
end $$
delimiter ;
drop procedure save_customer;

delimiter $$
create procedure search_customer(
	in s_name varchar(30)
)
begin
	select * from digital_contact where customer_name = s_name;
end $$
delimiter ;
drop procedure change_customer_number;

delimiter $$
create procedure change_customer_number(
	in s_name varchar(30),
    in phone char(10)
)
begin
	update digital_contact set phone_number=phone where customer_name = s_name;
end $$
delimiter ;
drop procedure change_customer_number;

select * from digital_contact;

delimiter $$
create procedure delete_contact(
	in s_name varchar(30)
)
begin
	delete from digital_contact where customer_name = s_name;
end $$
delimiter ;
drop procedure delete_contact;


create table bibek_new_contact_book(
	customer_id int primary key auto_increment,
	customer_name varchar(30),
    phone_number char(10),
    email varchar(100),
    city varchar(50)
);

delimiter $$

create procedure add_contact(
    in p_name varchar(30),
    in p_number char(10),
    in p_mail varchar(100),
    in p_city varchar(100)
)
begin
    if p_name = '' or p_number = '' then
        select 'name and phone cannot be empty' as message;
    else
        insert into  bibek_new_contact_book (customer_name, phone_number, email, city)
        values (p_name, p_number, p_mail, p_city);
        select last_insert_id() as contact_id,
               'contact saved successfully' as message;
    end if;
end $$

delimiter ;

drop procedure add_contact;

delimiter $$
create procedure  search(
	in s_name varchar(30)
)
begin
	select * from digital_contact where customer_name like concat('%', s_name, '%');
end $$
delimiter ;

delimiter $$

create procedure update_phone(
    in p_contact_id int,
    in p_new_phone char(10)
)
begin
    declare v_count int;
    select count(*) into v_count
    from digital_contact
    where contact_id = p_contact_id;
    if v_count > 0 then
        update digital_contact set phone_number = p_new_phone where contact_id = p_contact_id;
        select 'number updated successful' as message;
    else
        select 'contact not found' as message;
    end if;
end $$

delimiter ;

delimiter $$

create procedure delete_contact(
    in p_contact_id int
)
begin
    declare v_count int;
    select count(*) into v_count
    from digital_contact
    where contact_id = p_contact_id;
    if v_count > 0 then
        delete from digital_contact where contact_id = p_contact_id;
        select 'contact deleted successfully' as message;
    else
        select 'contact not found' as message;
    end if;
end $$

delimiter ;


