set termout off
@325design
set termout on
@325pop

select *
from staff
right join store
on staff.store_id = store.store_id;

select * 
from client;
