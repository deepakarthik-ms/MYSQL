 -- creating  new database
 create database if not exists Movies;
 
 -- selecting database
 use movies;
 
 create table telugu_movies(
 id int,
 movie_name varchar(30),
 rating float,
 geners varchar(30)
 );
 create table Actors(
 Actor_id int,
 Actor_name varchar(50),
 Actor_Gender ENUM("Male","Female"),
 Actor_Age tinyint,
 Movie_Id int
 );
 create table if not exists actors(
 actor_id int,
 actor_name varchar(50),
 actor_enum("Male","Female"),
 age tinyint,
 Movie_id int);
 describe telugu_movies;
 describe actors;
 Alter Table Actors ADD COLUMN City varchar(30);
Alter table Actors ADD COLUMN No_of_Movies tinyint;
Alter table Actors MODIFY COLUMN ACTOR_Gender enum("M","F");

-- inserting data by using direct values
insert into telugu_movies values(1,'KGF',8.0,'Action'),
(2,'Bahubali',9,'Drama');
-- extract data from table
select *from telugu_movies;
insert into telugu_movies (movie_name,id,geners,rating) values('KGF2',3,'Action',8.5);
insert into telugu_movies (movie_name,geners,rating,id) values('AOT','Motivation',10,4),
('Color Photo','Love',9,5);