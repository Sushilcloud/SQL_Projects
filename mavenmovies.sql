select * from actor; -- Lists all actors

select * from film; -- Lists all films

select * from film_actor; -- Lists all film-actor relationships

-- where clause examples
select * from actor where first_name = 'PENELOPE'; -- Lists all actors with first name PENELOPE
select * from actor where last_name = 'GUINESS'; -- Lists all actors with last name GUINESS
select * from actor where first_name = 'PENELOPE' and last_name = 'GUINESS'; -- Lists all actors with first name PENELOPE and last name GUINESS

-- like clause examples



select * from actor where first_name like 'P%'; -- Lists all actors with first name starting with P
select * from actor where last_name like '%S'; -- Lists all actors with last name ending with S
select * from actor where first_name like '%E%'; -- Lists all actors with first name containing E
select * from actor where last_name like '_A%'; -- Lists all actors with last name having A as second letter
select * from actor where last_name like '____'; -- Lists all actors with last name having exactly 4 letters    
select * from actor where last_name like 'A%S'; -- Lists all actors with last name starting with A and ending with S
select * from actor where last_name like 'A__S'; -- Lists all actors with last name starting with A and ending with S and having exactly 4 letters  
select * from actor where last_name like 'A%S%' -- Lists all actors with last name starting with A and having S somewhere after A   
select * from actor where last_name like 'A__S%' -- Lists all actors with last name starting with A and having S as third letter
select * from actor where last_name like 'A%S_' -- Lists all actors with last name starting with A and having S as second last letter
select * from actor where last_name like 'A_S_' -- Lists all actors with last name starting with A and having S as third letter and having exactly 4 letters
select * from actor where last_name like 'A_S%' -- Lists all actors with last name starting with A and having S as third letter
select * from actor where last_name like 'A__S_' -- Lists all actors with last name starting with A and having S as fourth letter and having exactly 5 letters
select * from actor where last_name like 'A___S%' -- Lists all actors with last name starting with A and having S as fifth letter
select * from actor where last_name like 'A%S__' -- Lists all actors with last name starting with A and having S as third last letter and having at least 4 letters
select * from actor where last_name like 'A%S___'; -- Lists all actors with last name starting with A and having S as fourth last letter and having at least 5 letters


SELECT DISTINCT country FROM country;
SELECT DISTINCT category_id from category; 

select * from actor -- Lists all actors

select DISTINCT first_name from actor; -- Lists all unique first names of actors
select DISTINCT last_name from actor; -- Lists all unique last names of actors
select DISTINCT first_name, last_name from actor; -- Lists all unique combinations of first names and last names of actors  
select DISTINCT first_name, last_name from actor where first_name = 'PENELOPE'; -- Lists all unique combinations of first names and last names of actors with first name PENELOPE


--  order by examples
select * from actor order by first_name; -- Lists all actors ordered by first name in ascending order
select * from actor order by last_name; -- Lists all actors ordered by last name in ascending order
select * from actor order by first_name desc; -- Lists all actors ordered by first name in descending order
select * from actor order by last_name desc; -- Lists all actors ordered by last name in descending order
select * from actor order by first_name, last_name; -- Lists all actors ordered by first name in ascending order and then by last name in ascending order
select * from actor order by last_name, first_name; -- Lists all actors ordered by last name in ascending order and then by first name in ascending order
select * from actor order by first_name desc, last_name; -- Lists all actors ordered by first name in descending order and then by last name in ascending order
select * from actor order by last_name desc, first_name; -- Lists all actors ordered by last name in descending order and then by first name in ascending order
select * from actor order by first_name, last_name desc; -- Lists all actors ordered by first name in ascending order and then by last name in descending order

-- limit examples
select * from actor limit 5; -- Lists first 5 actors
select * from actor limit 10; -- Lists first 10 actors  
select * from actor limit 5 offset 5; -- Lists 5 actors starting from 6th actor
select * from actor limit 10 offset 10; -- Lists 10 actors starting from 11th actor
select * from actor order by first_name limit 5; -- Lists first 5 actors ordered by first name in ascending order
select * from actor order by last_name limit 5; -- Lists first 5 actors ordered by last name in ascending order
select * from actor order by first_name desc limit 5; -- Lists first 5 actors ordered by first name in descending order
select * from actor order by last_name desc limit 5; -- Lists first 5 actors ordered by last name in descending order
select * from actor order by first_name limit 5 offset 5; -- Lists 5 actors starting from 6th actor ordered by first name in ascending order

-- combining where, order by and limit
select * from actor where first_name = 'PENELOPE' order by last_name; -- Lists all actors with first name PENELOPE ordered by last name in ascending order
select * from actor where first_name = 'PENELOPE' order by last_name desc; -- Lists all actors with first name PENELOPE ordered by last name in descending order
select * from actor where first_name = 'PENELOPE' order by last_name limit 5; -- Lists first 5 actors with first name PENELOPE ordered by last name in ascending order
select * from actor where first_name = 'PENELOPE' order by last_name limit 5 offset 5; -- Lists 5 actors starting from 6th actor with first name PENELOPE ordered by last name in ascending order

-- combining where, like, order by and limit
select * from actor where first_name like 'P%' order by last_name; -- Lists all actors with first name starting with P ordered by last name in ascending order
select * from actor where first_name like 'P%' order by last_name desc; -- ListS all actors with first name starting with P ordered by last name in descending order
select * from actor where first_name like 'P%' order by last_name limit 5; -- Lists first 5 actors with first name starting with P ordered by last name in ascending order
select * from actor where first_name like 'P%' order by last_name limit 5 offset 5; -- Lists 5 actors starting from 6th actor with first name starting with P ordered by last name in ascending order        

-- combining where, like, order by and limit with distinct
select DISTINCT first_name, last_name from actor where first_name like 'P%' order by last_name; -- Lists all unique combinations of first names and last names of actors with first name starting with P ordered by last name in ascending order
select DISTINCT first_name, last_name from actor where first_name like 'P%' order by last_name desc; -- Lists all unique combinations of first names and last names of actors with first name starting with P ordered by last name in descending order
select DISTINCT first_name, last_name from actor where first_name like 'P%' order by last_name limit 5; -- Lists first 5 unique combinations of first names and last names of actors with first name starting with P ordered by last name in ascending order
select DISTINCT first_name, last_name from actor where first_name like 'P%' order by last_name limit 5 offset 5; -- Lists 5 unique combinations of first names and last names of actors starting from 6th actor with first name starting with P ordered by last name in ascending order 

-- count examples
select count(*) from actor; -- Counts total number of actors
select count(distinct first_name) from actor; -- Counts total number of unique first names of
select count(distinct last_name) from actor; -- Counts total number of unique last names of actors
select count(distinct first_name, last_name) from actor; -- Counts total number of unique combinations of first names and last names of actors
select count(*) from actor where first_name = 'PENELOPE'; -- Counts total number of actors with first name PENELOPE
select count(*) from actor where last_name = 'GUINESS'; -- Counts total number of actors with last name GUINESS

-- combining count with where, like, order by and limit
select count(*) from actor where first_name like 'P%'; -- Counts total number of actors with first name starting with P
select count(*) from actor where first_name like 'P%' order by last_name; -- Counts total number of actors with first name starting with P ordered by last name in ascending order 

-- combining count with where, like, order by and limit with distinct
select count(distinct first_name, last_name) from actor where first_name like 'P%'; -- Counts total number of unique combinations of first names and last names of actors with first name starting with P
select count(distinct first_name, last_name) from actor where first_name like 'P%' order by last_name; -- Counts total number of unique combinations of first names and last names of actors with first name starting with P ordered by last name in ascending order
select count(distinct first_name, last_name) from actor where first_name like 'P%' order by last_name limit 5; -- Counts first 5 unique combinations of first names and last names of actors with first name starting with P ordered by last name in ascending order
select count(distinct first_name, last_name) from actor where first_name like 'P%' order by last_name limit 5 offset 5; -- Counts 5 unique combinations of first names and last names of actors starting from 6th actor with first name starting with P ordered by last name in ascending order                