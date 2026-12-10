-- Need numbers in the table!
begin
    for id in 1..15 loop
        insert into client (client_id, is_student, is_customer, acct_bal, client_phone) values (id, mod(id, 2), mod(id + 1, 2), DBMS_RANDOM.VALUE(11111, 99999), );
    end loop;
    for id in 1..15 loop
	insert into staff (loan_id, book_id) values (id, 6 - id);
    end loop;
end;
/
