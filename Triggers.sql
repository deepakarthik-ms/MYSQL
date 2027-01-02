use bank;

-- create transactions table
create table Transactions(
TransID int auto_increment primary key,
AccNo int not null,
tranType enum('credit','debit'),
Amount decimal(10,2),
created_at timestamp default current_timestamp
);
select * from Transactions;

-- Create a trigger on acconts table, whenever any transaction happens
delimiter $$
CREATE TRIGGER transaction_trigger
AFTER UPDATE
ON ACCOUNTS
FOR EACH ROW
BEGIN
	INSERT INTO TRANSACTIONS(AccNo,trantype,Amount)
    values(OLD.AccNo,IF(OLD.Amount > NEW.Amount,'Debit','Credit'),
    ABS(OLD.Amount - NEW.Amount));
    END $$
    DELIMITER ;
    
SHOW TRIGGERS;

-- WITHDRAW 1000 FROM ACCOUNT 101
select * from accounts;
update accounts set Amount = Amount -1000 where AccNo = 101;
SET SQL_SAFE_UPDATES=0;

select * from Transactions;

-- Call Transfer procedure
Call Transfer(101,102,200);
describe transactions;

drop trigger transaction_trigger;
alter table accounts
rename column Acc_No to AccNo;
    