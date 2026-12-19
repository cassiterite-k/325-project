-- Cass Krosby, Drew Xavier, Maya Everakes
-- CS 325 Fall 2026
-- Last Modified: 12-17-2026


set termout off
@325design
@325pop
set termout on

ttitle 'RIP. Art Studio and Store';
btitle 'Cass Krosby, Drew Xavier, Maya Everakes';
set linesize 120;
set pagesize 20;
column "Store"            format a15;
column "Item Name"        format a22;
column "Class Name"       format a25;
column "Teacher"          format a20;
column "Artist"           format a20;
column "Client Name"      format a22;
column "Discipline"       format a15;
column "Showcase"         format a25;
column "Membership"       format a18;
column "Showcase"         format a25;
break on "Client Name" skip 1;

spool 325query-results.txt

prompt Query 1: Show which items each client has purchased.
select client_fname || ' ' || client_lname as "Client Name",
       item_name as "Item Name"
from item
natural join items_purchased
natural join client
order by client_fname, item_name;

prompt Query 2: Show which teacher teaches each student, based on the classes the student is enrolled in.
select client_fname || ' ' || client_lname as "Client Name",
       staff_fname || ' ' || staff_lname as "Teacher Name"
from client
natural join student_class_enrolled
natural join teacher
natural join staff
order by client_fname;


clear breaks;

prompt
prompt Query 3: Show the number of distinct items, total units, and total stock value held at each store that has more than 50 units on hand.
select s.location as "Store",
       count(i.item_id)             as "Distinct Items",
       sum(inv.quantity)            as "Total Units",
       sum(inv.quantity * i.item_cost) as "Stock Value"
from store s
join inventory inv on s.store_id = inv.store_id
join item i        on inv.item_id = i.item_id
group by s.location
having sum(inv.quantity) > 50
order by "Stock Value" desc;

prompt
prompt Query 4: Show how many students are enrolled in each class, including classes that have no students.
select c.class_name as "Class Name",
       c.class_cost as "Cost",
       count(sce.client_id) as "Students Enrolled"
from class c
left join student_class_enrolled sce on c.class_id = sce.class_id
group by c.class_name, c.class_cost
order by count(sce.client_id) desc, c.class_name;

prompt
prompt Query 5: Show unsold items that either cost more than 5 or are not stocked at any store.
select item_id as "Item ID",
       item_name as "Item Name",
       item_cost as "Cost"
from item
where item_id not in (select item_id from items_purchased)
  and (item_cost > 5
       or item_id not in (select item_id from inventory))
order by item_cost desc;

prompt
prompt Query 6: Show non-animation classes that cost more than the average class price but no more than 120.
select class_name as "Class Name",
       class_cost as "Cost"
from class
where class_cost > (select avg(class_cost) from class)
  and class_cost <= 120
  and class_name not like '%Animation%'
order by class_cost desc;

prompt
prompt Query 7: Show how many items each commissioned artist has worked on.
select st.staff_fname || ' ' || st.staff_lname as "Artist",
       a.showcase as "Showcase",
       a.commission as "Commission",
       count(aw.item_id) as "Items Made"
from staff st
join artist a        on st.staff_id = a.staff_id
join artist_works aw on a.staff_id = aw.staff_id
where a.commission > 0
  and st.is_artist = 1
  and st.salary > 30000
group by st.staff_fname, st.staff_lname, a.showcase, a.commission
order by count(aw.item_id) desc, "Artist";

prompt
prompt Query 8: Show each customers membership, number of items bought, and total spent since November 1, 2026.
select trim(c.client_fname) || ' ' || trim(c.client_lname) as "Client Name",
       nvl(cu.membership, 'None') as "Membership",
       count(ip.item_id) as "Items Bought",
       sum(i.item_cost)  as "Total Spent"
from client c
join customer cu       on c.client_id = cu.client_id
join items_purchased ip on cu.client_id = ip.client_id
join item i            on ip.item_id = i.item_id
where ip.purchase_date >= to_date('2026-11-01', 'YYYY-MM-DD')
  and ip.purchase_date <  to_date('2027-01-01', 'YYYY-MM-DD')
  and i.item_cost > 0
group by c.client_fname, c.client_lname, cu.membership
order by sum(i.item_cost) desc;

prompt
prompt Query 9: Show upcoming classes with their store, teacher, date, length, and cost, limited to expensive or long classes.
select s.location as "Store",
       c.class_name as "Class Name",
       st.staff_fname || ' ' || st.staff_lname as "Teacher",
       sco.class_date as "Date",
       sco.class_length as "Hours",
       c.class_cost as "Cost"
from store_classes_offered sco
join store s  on sco.store_id = s.store_id
join class c  on sco.class_id = c.class_id
join staff st on sco.teacher  = st.staff_id
where sco.class_date >= to_date('2027-01-01', 'YYYY-MM-DD')
  and (c.class_cost >= 100 or sco.class_length >= 3)
order by sco.class_date, c.class_cost desc;

prompt
prompt Query 10: Show the students who are enrolled in more than one class and their art discipline.
select trim(c.client_fname) || ' ' || trim(c.client_lname) as "Client Name",
       s.art_dcpln as "Discipline",
       s.enrolled_len as "Years Enrolled"
from client c
join student s on c.client_id = s.client_id
where s.client_id in (select client_id
                      from student_class_enrolled
                      group by client_id
                      having count(class_id) > 1)
order by "Client Name";

prompt
prompt Query 11: Show low-stock, inexpensive items that have not been restocked since mid 2026, with the store that holds them.
select s.location as "Store",
       i.item_name as "Item Name",
       inv.quantity as "Quantity",
       inv.last_stocked as "Last Stocked"
from inventory inv
join store s on inv.store_id = s.store_id
join item i  on inv.item_id  = i.item_id
where inv.quantity < 30
  and i.item_cost < 15
  and inv.last_stocked < to_date('2026-07-01', 'YYYY-MM-DD')
order by inv.quantity;

prompt
prompt Query 12: Show artists who earn more than the average staff salary and either have a high commission or showcase paintings.
select st.staff_fname || ' ' || st.staff_lname as "Artist",
       s.location as "Store",
       round(st.salary, 2) as "Salary",
       a.showcase as "Showcase"
from staff st
join artist a on st.staff_id = a.staff_id
join store s  on st.store_id = s.store_id
where st.salary > (select avg(salary) from staff)
  and (a.commission >= 100 or a.showcase like '%Painting%')
order by st.salary desc;

prompt
prompt Query 13: Show the most expensive item that has been sold and who bought it.
select i.item_name as "Item Name",
       i.item_cost as "Cost",
       trim(c.client_fname) || ' ' || trim(c.client_lname) as "Client Name",
       ip.purchase_date as "Purchased"
from item i
join items_purchased ip on i.item_id = ip.item_id
join client c           on ip.client_id = c.client_id
where i.item_cost = (select max(item_cost)
                     from item
                     where item_id in (select item_id from items_purchased));

prompt
prompt Query 14: Show the items that come in more than three colors and how many colors each has.
select i.item_name as "Item Name",
       i.item_cost as "Cost",
       count(ic.item_color) as "Colors Available"
from item i
join item_colors ic on i.item_id = ic.item_id
group by i.item_name, i.item_cost
having count(ic.item_color) > 3
order by count(ic.item_color) desc, i.item_name;

prompt
prompt Query 15: Show the number of teaching or art staff, and their salary range and average, for each art discipline.
select st.art_dcpln as "Discipline",
       count(*)                 as "Staff",
       round(avg(st.salary), 2) as "Avg Salary",
       min(st.salary)           as "Lowest",
       max(st.salary)           as "Highest"
from staff st
where st.is_teacher = 1 or st.is_artist = 1
group by st.art_dcpln
order by avg(st.salary) desc;

prompt
prompt Query 16: Show students whose account balance is higher than the average balance of all clients.
select trim(c.client_fname) || ' ' || trim(c.client_lname) as "Client Name",
       s.art_dcpln as "Discipline",
       round(c.acct_bal, 2) as "Account Balance"
from client c
join student s on c.client_id = s.client_id
where c.acct_bal > (select avg(acct_bal) from client)
  and s.enrolled_len >= 1
  and c.is_student = 1
order by c.acct_bal desc;

prompt
prompt Query 17: Show teachers with a clean record, the class they teach, and their store, limited to pricey classes or pottery teachers.
select st.staff_fname || ' ' || st.staff_lname as "Teacher",
       c.class_name as "Class Name",
       s.location as "Store",
       t.offc_hrs as "Office Hours"
from teacher t
join staff st on t.staff_id = st.staff_id
join class c  on t.class_id = c.class_id
join store s  on st.store_id = s.store_id
where t.crim_rec = 0
  and (c.class_cost > 75 or st.art_dcpln = 'Pottery')
order by st.staff_lname;

prompt
prompt Query 18: Show how many students each teacher has and the total tuition their class brings in.
select st.staff_fname || ' ' || st.staff_lname as "Teacher",
       c.class_name as "Class Name",
       count(sce.client_id) as "Students",
       sum(c.class_cost)    as "Total Tuition"
from teacher t
join staff st on t.staff_id = st.staff_id
join class c  on t.class_id = c.class_id
join student_class_enrolled sce on c.class_id = sce.class_id
group by st.staff_fname, st.staff_lname, c.class_name
having count(sce.client_id) >= 1
order by sum(c.class_cost) desc;

prompt
prompt Query 19: Show stores that open at 9 or 10 in the morning and do not offer any classes.
select store_id as "Store ID",
       location as "Store",
       store_hrs as "Hours"
from store
where store_id not in (select store_id from store_classes_offered)
  and (store_hrs like '09%' or store_hrs like '10%')
order by location;

prompt
prompt Query 20: Show items that are stocked at more than one store, with the number of stores and total units across them.
select i.item_name as "Item Name",
       count(inv.store_id)  as "Stores Stocking",
       sum(inv.quantity)    as "Total Units"
from item i
join inventory inv on i.item_id = inv.item_id
group by i.item_name
having count(inv.store_id) > 1
order by sum(inv.quantity) desc;

prompt
prompt Query 21: Show members who bought an item available in several colors since November 1, 2026.
select trim(c.client_fname) || ' ' || trim(c.client_lname) as "Client Name",
       cu.membership as "Membership",
       i.item_name as "Item Name",
       ip.purchase_date as "Purchased"
from client c
join customer cu        on c.client_id = cu.client_id
join items_purchased ip on cu.client_id = ip.client_id
join item i             on ip.item_id = i.item_id
where ip.item_id in (select item_id
                     from item_colors
                     group by item_id
                     having count(item_color) >= 3)
  and ip.purchase_date >= to_date('2026-11-01', 'YYYY-MM-DD')
  and cu.membership is not null
order by ip.purchase_date;

prompt
prompt Query 22: Show the number of teachers and artists, total payroll, and average salary at each store.
select s.location as "Store",
       count(st.staff_id)        as "Staff",
       sum(st.salary)            as "Total Payroll",
       round(avg(st.salary), 2)  as "Avg Salary"
from store s
join staff st on s.store_id = st.store_id
where st.is_teacher = 1 or st.is_artist = 1
group by s.location
order by sum(st.salary) desc;

prompt
prompt Query 23: Show the artist who earns the highest commission, with their showcase and store.
select st.staff_fname || ' ' || st.staff_lname as "Artist",
       a.showcase as "Showcase",
       a.commission as "Commission",
       s.location as "Store"
from artist a
join staff st on a.staff_id = st.staff_id
join store s  on st.store_id = s.store_id
where a.commission = (select max(commission) from artist);

prompt
prompt Query 24: Show students who share an art discipline with a staff member, along with that staff member and their store.
select trim(c.client_fname) || ' ' || trim(c.client_lname) as "Client Name",
       s.art_dcpln as "Discipline",
       st.staff_fname || ' ' || st.staff_lname as "Staff Member",
       sto.location as "Store"
from client c
join student s on c.client_id = s.client_id
join staff st  on s.art_dcpln = st.art_dcpln
join store sto on st.store_id = sto.store_id
where st.salary > 30000
  and (st.is_teacher = 1 or st.is_artist = 1)
order by s.art_dcpln, "Client Name";

@cleanup
spool off
