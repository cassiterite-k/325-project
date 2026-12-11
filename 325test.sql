set termout off
@325design
@325pop
set termout on

ttitle 'RIP. Art Studio and Store';
btitle 'Cass Krosby, Drew Xavier, Maya Everakes';
set pagesize 20;
break on "Client Name" skip 1;

select client_fname || ' ' || client_lname as "Client Name",
       item_name as "Item Name"
from item
natural join items_purchased
natural join client
order by client_fname, item_name;

select client_fname || ' ' || client_lname as "Client Name",
       staff_fname || ' ' || staff_lname as "Teacher Name"
from client
natural join student_class_enrolled
natural join teacher
natural join staff
order by client_fname;
