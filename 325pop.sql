-- Need numbers in the table!
begin
    for id in 1..4 loop
        insert into client (client_id, is_student, is_customer, client_fname, client_lname, acct_bal, client_email, client_phone) 
        values (id, mod(id, 2), mod(id + 1, 2), '', '', DBMS_RANDOM.VALUE(11111, 99999), '', to_char(DBMS_RANDOM.VALUE(1111111111, 9999999999)));
    end loop;
    for id in 1..4 loop
	insert into staff (staff_id, is_teacher, is_artist, staff_fname, staff_lname, art_dcpln, salary, store_id, staff_email, staff_phone) 
        values (id, 6 - id);
    end loop;
end;
/
