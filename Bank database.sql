create database Bank;

use Bank;
create table Accounts(
Acc_No int,
Name varchar(20),
Amount int
);

insert into Accounts(Acc_No,Name,Amount)
values(101,'Raju',5000),(102,'Mahi',2000),(103,'Vignesh',10000);
select * from Accounts;

-- Transfer 3000 from vignesh acc to Raju acc
set sql_safe_updates=0;

Start transaction;
-- Debit operation
Update accounts set amount = amount -3000 where Acc_No =103;

-- credit operation
update accounts set amount = amount + 3000 where Acc_No =101;

rollback;
commit;

-- Transfer 1000 to Mahi and vignesh from raju

Start transaction;
-- Debit operation
Update accounts set amount = amount -1000 where Acc_No =101;
-- credit operation
update accounts set amount = amount + 1000 where Acc_No =102;
select * from Accounts;
savepoint sp1;

-- Debit operation
Update accounts set amount = amount -1000 where Acc_No =101;

-- credit operation
update accounts set amount = amount + 1000 where Acc_No =104;
rollback to sp1;

-- After the operations either we will commit or rollback

-- create procedure without parameters

Delimiter //
create procedure get_accounts()
begin
select * from accounts;
end //
Delimiter ;

-- Call procedure
call get_accounts();

-- Creaate procedure, that should return the records which is more than some 'x' amount
delimiter //
create procedure get_high_balance_accounts(in val int)
begin
select * from accounts where amount> val;
end //
delimiter ;

-- call procedure
call get_high_balance_accounts(5000);

select * from accounts where amount> 3000;

-- create procedure out parameter
-- Return the total accounts count

delimiter //
create procedure total_accounts(out count int)
begin
select count(*) into count from accounts;
end //
delimiter ;
-- call procedure
set @total =0;           				-- initalize variable
call total_accounts(@total);

select @total;      					-- select data from variable

-- create procedure to find the accounts count, those accounts amount is more than some 'x' amount

delimiter //
create procedure accounts_count(in x int, out count int)
begin
select count(*) into count from accounts where amount > x;
end //
delimiter ;
-- call procedure
set @total =0 ;
call accounts_count(3000,@total);
select @total;

use bank;

-- create a procedure to transfer amount
delimiter //
create procedure transfer(in sender int,in receiver int, in transfer_amount int)
begin
	declare row1 int default 0;
    declare row2 int default 0;
 start transaction;
 -- debit operation
 update accounts set amount = amount - transfer_amount where acc_no = sender and amount > transfer_amount;
 set row1 = row_count();
 -- credit operation
 update accounts set amount = amount + transfer_amount where acc_no = Receiver;
 set row2 = row_count();
 if row1 =1 and row2 =1 then
	commit;
    else
		rollback;
	end if;
end //
delimiter ;
select * from accounts;
call transfer(103,101,2000);
set sql_safe_updates =0;
 rollback;
 
-- create a procedure whether a number positive,negitive or zero
delimiter //
create procedure finding_number(in x int)
begin
	if x > 0 then 
        select 'Positive' as result;
	elseif x< 0 then 
		select 'negative' as result;
    else
		select 'zero' as result;
    end if;
end //
delimiter ;
call finding_number(14)
