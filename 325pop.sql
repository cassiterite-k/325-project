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

prompt inserting into store:

insert into store (store_id, location, store_hrs)
values ('00001', 'Arcata', '09:00-18:30');

insert into store (store_id, location, store_hrs)
values ('00002', 'San Francisco', '08:00-17:30');

insert into store (store_id, location, store_hrs)
values ('00003', 'New York', '09:00-20:00');

insert into store (store_id, location, store_hrs)
values ('00004', 'Houston', '10:00-19:30');

insert into store (store_id, location, store_hrs)
values ('00005', 'Chicago', '08:00-16:00');

insert into store (store_id, location, store_hrs)
values ('00006', 'Los Angeles', '09:00-18:00');

insert into store (store_id, location, store_hrs)
values ('00007', 'Brooklyn', '10:00-20:00');

insert into store (store_id, location, store_hrs)
values ('00008', 'Guangzhou', '08:00-16:45');

insert into store (store_id, location, store_hrs)
values ('00009', 'Lagos', '09:30-18:30');

insert into store (store_id, location, store_hrs)
values ('00010', 'Chengdu', '09:30-18:30');

insert into store (store_id, location, store_hrs)
values ('00011', 'Mumbai', '10:00-18:30');

insert into store (store_id, location, store_hrs)
values ('00012', 'Sao Paulo', '11:00-18:55');

insert into store (store_id, location, store_hrs)
values ('00013', 'Tokyo', '08:15-14:30');

insert into store (store_id, location, store_hrs)
values ('00014', 'Paris', '09:00-18:00');

insert into store (store_id, location, store_hrs)
values ('00015', 'Venice', '09:30-17:30');

prompt inserting into client and staff
-- Need numbers in the tables!
begin
    for id in 20001..20008 loop
        insert into client (client_id, is_student, is_customer, client_fname, client_lname, acct_bal, client_email, client_phone) 
        values (to_char(id, 'fm00000'), mod(id, 2), mod(id + 1, 2), 'a', 'a', DBMS_RANDOM.VALUE(11111, 99999), 'a', to_char(DBMS_RANDOM.VALUE(1111111111, 9999999999), 'fm0000000000'));
    end loop;
    for id in 10001..10008 loop
	insert into staff (staff_id, is_teacher, is_artist, staff_fname, staff_lname, art_dcpln, salary, store_id, staff_email, staff_phone) 
        values (to_char(id, 'fm00000'), mod(id, 2), mod(id + 1, 2), 'a', 'a', 'a', DBMS_RANDOM.VALUE(30000, 60000), to_char(id - 10000, 'fm00000'), 'a', to_char(DBMS_RANDOM.VALUE(1111111111, 9999999999), 'fm0000000000'));
    end loop;
end;
/

update client
set client_fname = 'James',
    client_lname = 'Sloan',
    client_email = 'jslo@gmail.com'
where client_id  = '20005';
update client
set client_fname = 'Simnee',
    client_lname = 'Kirchen',
    client_email = 'skirch@aol.com'
where client_id  = '20006';
update client
set client_fname = 'Benny',
    client_lname = 'Lang',
    client_email = 'blang@gmail.com'
where client_id  = '20007';
update client
set client_fname = 'Terrence',
    client_lname = 'Howard',
    client_email = 'thow@proton.me'
where client_id  = '20008';
update client
set client_fname = 'Eveline',
    client_lname = 'Stevens',
    client_email = 'estev@gmail.com'
where client_id  = '20001';
update client
set client_fname = 'Megan',
    client_lname = 'Astoria',
    client_email = 'mast@gmail.com'
where client_id  = '20002';
update client
set client_fname = 'Phil',
    client_lname = 'Sloan',
    client_email = 'psloan@gmail.com'
where client_id  = '20003';
update client
set client_fname = 'Jaimee',
    client_lname = 'Astoria',
    client_email = 'jast@gmail.com'
where client_id  = '20004';

update staff
set staff_fname = 'Marge',
    staff_lname = 'Angelia',
    art_dcpln   = 'Sculpture',
    staff_email = 'mangle@gmail.com'
where staff_id  = '10001';
update staff
set staff_fname = 'Tex',
    staff_lname = 'Karly',
    art_dcpln   = 'Animation',
    staff_email = 'tkarl@gmail.com'
where staff_id  = '10002';
update staff
set staff_fname = 'Laurie',
    staff_lname = 'Tigre',
    art_dcpln   = 'Pottery',
    staff_email = 'ltig@gmail.com'
where staff_id  = '10003';
update staff
set staff_fname = 'Berry',
    staff_lname = 'Caelie',
    art_dcpln   = 'Sculpture',
    staff_email = 'bcael@gmail.com'
where staff_id  = '10004';
update staff
set staff_fname = 'Terrence',
    staff_lname = 'Knowles',
    art_dcpln   = 'Pottery',
    staff_email = 'tknowl@gmail.com'
where staff_id  = '10005';
update staff
set staff_fname = 'Yanny',
    staff_lname = 'Laurels',
    art_dcpln   = 'Painting',
    staff_email = 'yl1@aol.com'
where staff_id  = '10006';
update staff
set staff_fname = 'Todd',
    staff_lname = 'Stevens',
    art_dcpln   = 'Mound Making',
    staff_email = 'wwc@aol.com'
where staff_id  = '10007';
update staff
set staff_fname = 'Robert',
    staff_lname = 'Caine',
    art_dcpln   = 'Animation',
    staff_email = 'rscaine@gmail.com'
where staff_id  = '10008';

prompt inserting into class

insert into class (class_id, class_name, class_cost)
values ('00101','Intro to Drawing', 40);

insert into class (class_id, class_name, class_cost)
values ('00102','Intro to Pottery', 100);

insert into class (class_id, class_name, class_cost)
values ('00103','Intro to Painting', 80);

insert into class (class_id, class_name, class_cost)
values ('00104','Intro to Animation', 60);

insert into class (class_id, class_name, class_cost)
values ('00105','Color Theory', 50);

insert into class (class_id, class_name, class_cost)
values ('00202','Advanced Sculpture', 110);

insert into class (class_id, class_name, class_cost)
values ('00201','Charcoal Drawing', 75);

insert into class (class_id, class_name, class_cost)
values ('00203','Acrylic Painting', 80);

insert into class (class_id, class_name, class_cost)
values ('00213','Watercolor Painting', 70);

insert into class (class_id, class_name, class_cost)
values ('00106','Shape and Space', 50);

insert into class (class_id, class_name, class_cost)
values ('00204','Intermediate Animation', 65);

insert into class (class_id, class_name, class_cost)
values ('00214','Advanced Animation', 70);

insert into class (class_id, class_name, class_cost)
values ('00107','Collage and Scrapbooking', 50);

insert into class (class_id, class_name, class_cost)
values ('00108','Woodcarving', 90);

insert into class (class_id, class_name, class_cost)
values ('00302','Stone Sculpture', 150);

prompt inserting into teacher

insert into teacher (staff_id, class_id, crim_rec, offc_hrs)
values ('10001', '00202', 0, '10:00-13:00');

insert into teacher (staff_id, class_id, crim_rec, offc_hrs)
values ('10005', '00104', 0, '08:00-11:30');

insert into teacher (staff_id, class_id, crim_rec, offc_hrs)
values ('10003', '00102', 0, '10:00-12:00');

insert into teacher (staff_id, class_id, crim_rec, offc_hrs)
values ('10007', '00302', 1, '12:30-14:45');


prompt inserting into artist

insert into artist (staff_id, showcase, commission)
values ('10002', 'Animated Short Film', 127);

insert into artist (staff_id, showcase, commission)
values ('10004', 'Stone Sculpture', 400);

insert into artist (staff_id, showcase, commission)
values ('10006', 'Watercolor Paintings', 0);

insert into artist (staff_id, showcase, commission)
values ('10008', 'Monochrome Charcoal Art', 65);




prompt inserting into student

insert into student (client_id, art_dcpln, enrolled_len)
values ('20001', 'Pottery', 2);

insert into student (client_id, art_dcpln, enrolled_len)
values ('20005', 'Animation', 1);

insert into student (client_id, art_dcpln, enrolled_len)
values ('20003', 'Sculpture', 3);

insert into student (client_id, art_dcpln, enrolled_len)
values ('20007', 'Sculpture', 2);


prompt inserting into customer

insert into customer (client_id, membership)
values ('20002','Gold Member');
insert into customer (client_id, membership)
values ('20004','C-Card Member');
insert into customer (client_id, membership)
values ('20006','Lumberjack 5-Day');
insert into customer (client_id, membership)
values ('20008','');	
	
prompt inserting into student_class_enrolled

insert into student_class_enrolled (client_id, class_id)
values ('20001', '00202');

insert into student_class_enrolled (client_id, class_id)
values ('20005', '00104');

insert into student_class_enrolled (client_id, class_id)
values ('20005', '00102');

insert into student_class_enrolled (client_id, class_id)
values ('20003', '00302');

insert into student_class_enrolled (client_id, class_id)
values ('20007', '00104');

insert into student_class_enrolled (client_id, class_id)
values ('20007', '00202');


prompt inserting into store_classes_offered 
	
insert into store_classes_offered (store_id, class_id, teacher, class_date, class_length)
values ('00001', '00302', '10007', to_date('2027-01-14', 'YYYY-MM-DD'), 3);

insert into store_classes_offered (store_id, class_id, teacher, class_date, class_length)
values ('00002', '00102', '10003', to_date('2027-01-14', 'YYYY-MM-DD'), 2);

insert into store_classes_offered (store_id, class_id, teacher, class_date, class_length)
values ('00003', '00104', '10005', to_date('2027-01-14', 'YYYY-MM-DD'), 1);

insert into store_classes_offered (store_id, class_id, teacher, class_date, class_length)
values ('00004', '00202', '10001', to_date('2027-01-14', 'YYYY-MM-DD'), 2);

	
prompt inserting into item

insert into item (item_id, item_name, item_cost)
values ('00001', 'sketchbook', 10);

insert into item (item_id, item_name, item_cost)
values ('00002', 'pencil', 0.5);

insert into item (item_id, item_name, item_cost)
values ('00003', 'pen', 1);

insert into item (item_id, item_name, item_cost)
values ('00004', 'eraser', 1);

insert into item (item_id, item_name, item_cost)
values ('00005', 'watercolor paint', 4);
	
insert into item (item_id, item_name, item_cost)
values ('00006', 'acrylic paint', 5);
	
insert into item (item_id, item_name, item_cost)
values ('00007', 'clay', 8);
	
insert into item (item_id, item_name, item_cost)
values ('00008', 'carving knife', 6);
	
insert into item (item_id, item_name, item_cost)
values ('00009', 'small paintbrush', 3);
	
insert into item (item_id, item_name, item_cost)
values ('00010', 'large paintbrush', 4);
	
insert into item (item_id, item_name, item_cost)
values ('00011', 'colored pencil', 0.6);
	
insert into item (item_id, item_name, item_cost)
values ('00012', 'easel', 20);
	
insert into item (item_id, item_name, item_cost)
values ('00013', 'small canvas', 10);
	
insert into item (item_id, item_name, item_cost)
values ('00014', 'large canvas', 16);
	
insert into item (item_id, item_name, item_cost)
values ('00015', 'vine charcoal', 4);

insert into item (item_id, item_name, item_cost)
values ('00016', 'compressed charcoal', 6);

insert into item (item_id, item_name, item_cost)
values ('00017', 'Film reel', 12);

insert into item (item_id, item_name, item_cost)
values ('00018', 'Sculpted piece', 10);

insert into item (item_id, item_name, item_cost)
values ('00019', 'Painting', 4);

insert into item (item_id, item_name, item_cost)
values ('00020', 'Charcoal portrait', 5);


prompt inserting into items_purchased 

insert into items_purchased (client_id, item_id, purchase_date)
values ('20002', '00002', '12JAN26');
insert into items_purchased (client_id, item_id, purchase_date)
values ('20002', '00016', '13JAN26');
insert into items_purchased (client_id, item_id, purchase_date)
values ('20004', '00003', '09JUN24');
insert into items_purchased (client_id, item_id, purchase_date)
values ('20004', '00004', '09JUN24');
insert into items_purchased (client_id, item_id, purchase_date)
values ('20006', '00004', '16MAY25');
insert into items_purchased (client_id, item_id, purchase_date)
values ('20006', '00005', '16MAY25');
insert into items_purchased (client_id, item_id, purchase_date)
values ('20008', '00006', '28FEB19');
insert into items_purchased (client_id, item_id, purchase_date)
values ('20008', '00007', '28FEB19');
insert into items_purchased (client_id, item_id, purchase_date)
values ('20004', '00001', '09JUN24');
	

prompt inserting into artist_works

insert into artist_works (staff_id, item_id)
values ('10002', '00017');
insert into artist_works (staff_id, item_id)
values ('10004', '00018');
insert into artist_works (staff_id, item_id)
values ('10006', '00019');
insert into artist_works (staff_id, item_id)
values ('10008', '00020');
insert into artist_works (staff_id, item_id)
values ('10002', '00020');
insert into artist_works (staff_id, item_id)
values ('10006', '00020');

	
prompt inserting into inventory

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00001', '00001', 25, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00001', '00002', 200, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00001', '00003', 100, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00001', '00004', 50, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00002', '00011', 250, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00002', '00001', 88, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00002', '00003', 130, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00002', '00015', 65, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00002', '00016', 58, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00003', '00008', 8, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00003', '00005', 38, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00003', '00012', 6, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00003', '00013', 19, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00003', '00014', 12, to_date('2026-01-01', 'YYYY-MM-DD'));

insert into inventory (store_id, item_id, quantity, last_stocked)
values ('00004', '00007', 23, to_date('2026-01-01', 'YYYY-MM-DD'));

	
prompt inserting into item_colors

insert into item_colors (item_id, item_color)
values ('00005','red');

insert into item_colors (item_id, item_color)
values ('00005','blue');

insert into item_colors (item_id, item_color)
values ('00005','yellow');

insert into item_colors (item_id, item_color)
values ('00005','green');

insert into item_colors (item_id, item_color)
values ('00005','grey');

insert into item_colors (item_id, item_color)
values ('00006','red');

insert into item_colors (item_id, item_color)
values ('00006','blue');

insert into item_colors (item_id, item_color)
values ('00006','yellow');

insert into item_colors (item_id, item_color)
values ('00006','white');

insert into item_colors (item_id, item_color)
values ('00006','black');

insert into item_colors (item_id, item_color)
values ('00011','red');

insert into item_colors (item_id, item_color)
values ('00011','blue');

insert into item_colors (item_id, item_color)
values ('00011','yellow');

insert into item_colors (item_id, item_color)
values ('00011','green');

insert into item_colors (item_id, item_color)
values ('00011','orange');

insert into item_colors (item_id, item_color)
values ('00011','purple');


