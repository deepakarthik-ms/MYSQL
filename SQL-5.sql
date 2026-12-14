create database datasets;
-- select database
use datasets;
-- change the sex column name to Gender
alter table tips rename column sex to Gender;
desc tips;
-- find total tip
select sum(tip) as Total_Tip from tips;

-- find the total records count
select * from tips;
 select count(*) as Total_Records from tips;
 
-- find the female records count
select count(*) as Female_Records from tips where Gender= "Female";

-- find the non-smoker records count and their total tip 
select count(*) as Non_Smoker,sum(tip) as Total_Tip from tips where smoker= "no";

-- find smoker records with size 2(descending order as per the tip)
select * from tips
where size =2 order by tip desc;

-- get the top 3 total bill records
select * from tips
order by total_bill desc limit 3;

-- get the top 2 male total bills
select * from tips
order by total_bill desc limit 2;

-- get size 2 count
select count(*) from tips where size =2;

-- get size 3 count
select count(*) from tips where size =3;
-- get size 4 count
select count(*) from tips where size =4;

-- get the 2's,3's and 4's size count
select size, count(*),sum(total_bill) from tips where size in(2,3,4) group by size;

-- get records count as per the gender
select Gender,count(*) from tips group by gender;

-- get the each size female records count
select size, count(*) from tips where Gender ="Female" group by size;

-- get each day total bill for smokers
-- (sort the records in descending order per the total_bill)
SELECT DAY,sum(total_bill) from tips where smoker ="yes" group by day order by sum(total_bill) desc;

-- get the each size male and female count
select size,gender, count(*) from tips group by size,gender;

-- get the smokers count as per the gender
select gender, count(*) as Total_smoker_count from tips where smoker ='yes' group by gender;

-- get the gender count as per the smoke
select gender,smoker, count(*) as Total_count from tips group by gender,smoker;
select * from tips;

-- 1.find the totalbill for size 2 and rounded to 2 decimal place
select Round(sum(total_bill),2) as Total_bill_Size2 from tips where size =2;

-- 2.find the totalbill, minimum, maximum and average bills of each size and return it as nearest interger
select size, Round(sum(total_bill),0), Round(min(total_bill),0), Round(max(total_bill),0), Round(Avg(total_bill),0) from tips group by size;

-- 3. Return the sizes total count which is more than 30
select size, count(*) as Total_Count from tips group by size having count(*)>30;

-- 3.1 Return the records count in descending order, which is day wise total count is more than 25
select day, count(*) as Total_count from tips
group by day
having Total_count>25
order by Total_count desc;

-- 4. find the which day more people came for food
select day, sum(size) as Total_Vistors_Day from tips
group by day
order by total_vistors_Day desc limit 1;

-- 5. find the maximum tip is given on as per the day
select day, max(tip) from tips
group by day;
-- 6. Return the people count
select size, sum(size) as total_count from tips
group by size;

-- 7. Return each size smoker count in descending order as per the count
select size, count(*) as total_count from tips
where smoker= "yes"
group by size
order by total_count desc;

-- 8. if() function syntax;
-- if(condition, true_exp, false_exp)
-- Return records as if smoker as 1 and non-smoker as 0
select smoker, if(smoker='yes',1,0),if(gender ='male',1,0) from tips;

-- 9.Return unique values in day field
select distinct day from tips;
select day from tips group by day;

-- 10. Return unique values in time
select distinct time from tips;

-- 11.Case when syntax
--/* Case WHEN condition THEN expression
-- WHEN condition THEN expression
-- ELSE expression
END*/
Select day, case when day ='thur' then 4 when day ='fri' then 5 when day ='sat' then 6 when day ='sun' then 7
END as Day_Number from tips;

-- below 12 - low, 15 to 30 - medium, above 30 - high
select total_bill, case when total_bill<15 then 'Low'
 when total_bill>15 and total_bill < 30 then 'Medium' 
 when total_bill>30 then 'High'
END as Catergory from tips;

select total_bill,
if(total_bill <=15, 'Low',if(15< total_bill <30, 'Medium','High')) as Catergory from tips;

