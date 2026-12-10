-- Cass Krosby, Drew Xavier, Maya Evarakes
-- CS325 Project Table Population

delete from item_colors;
delete from inventory;
delete from store_classes_offered;
delete from items_purchased;
delete from customer;
delete from student_class_enrolled;
delete from student;
delete from client;
delete from artist_works;
delete from artist;
delete from teacher;
delete from item;
delete from class;
delete from staff;
delete from store;

-- Need numbers in the tables!
begin
    for id in 1..4 loop
        insert into client (client_id, is_student, is_customer, client_fname, client_lname, acct_bal, client_email, client_phone) 
        values (to_char(id, 'fm00000'), mod(id, 2), mod(id + 1, 2), 'a', 'a', DBMS_RANDOM.VALUE(11111, 99999), 'a', to_char(DBMS_RANDOM.VALUE(1111111111, 9999999999), 'fm0000000000'));
    end loop;
    --for id in 1..4 loop
	--insert into staff (staff_id, is_teacher, is_artist, staff_fname, staff_lname, art_dcpln, salary, store_id, staff_email, staff_phone) 
        --values (to_char(id, 'fm00000'), mod(id, 2), mod(id + 1, 2), 'a', 'a', 'a', DBMS_RANDOM.VALUE(30000, 60000), to_char(id), 'a', to_char(DBMS_RANDOM.VALUE(1111111111, 9999999999), 'fm0000000000'));
    --end loop;
end;
/

update client
set client_fname = 'Eveline',
    client_lname = 'Stevens',
    client_email = 'estev@gmail.com'
where client_id  = '00001';
update client
set client_fname = 'Megan',
    client_lname = 'Astoria',
    client_email = 'mast@gmail.com'
where client_id  = '00002';
update client
set client_fname = 'Phil',
    client_lname = 'Sloan',
    client_email = 'psloan@gmail.com'
where client_id  = '00003';
update client
set client_fname = 'Jaimee',
    client_lname = 'Astoria',
    client_email = 'jast@gmail.com'
where client_id  = '00004';

update staff
set staff_fname = '',
    staff_lname = '',
    art_dcpln   = '',
    staff_email = ''
where staff_id  = '';

