-- creating new database hotel;

use hotel booking_system;
-- Creating hotels table
hotel_id int primary key auto_increment,
hotel_name varchar(100) not null,
hotel_type varchar(50) not null,
owner_name varchar(100) not null,
email varchar(50) unique,
phone varchar(15) unique,
address varchar(100) unique,
city varchar(50) unique,
state varchar(50) unique,
country varchar(50) unique,
pincode varchar(10),
star_rating int check(star_rating between 1 and 5),


