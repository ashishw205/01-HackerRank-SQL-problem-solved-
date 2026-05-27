/* 1. Query all columns for all American cities in the CITY table
 with populations larger than 100000. The CountryCode for America is USA*/
 select * from city
where population> 100000 and countrycode = 'USA';

/*
2.Query the NAME field for all American cities in the CITY table with 
populations larger than 120000. The CountryCode for America is USA.
*/
select name from city
where population > 120000 and countrycode = 'USA';

/*
3.Query all columns (attributes) for every row in the CITY table.
*/
select * from city;

/*
4.Query all columns for a city in CITY with the ID 1661.
*/
SELECT * from city
where id = 1661;

/*
5.uery all attributes of every Japanese city in the CITY table. The COUNTRYCODE for Japan is JPN.
*/
SELECT* FROM city
WHERE countrycode = 'JPN';

/*
6.Query the names of all the Japanese cities in the CITY table. The COUNTRYCODE for Japan is JPN.
*/
SELECT name from city
where countrycode = 'JPN';

/*
7.Query a list of CITY and STATE from the STATION table.
*/
SELECT city, state
from station;

/*
8.Query a list of CITY names from STATION for cities that have an even ID number.
 Print the results in any order, but exclude duplicates from the answer.
*/
SELECT DISTINCT CITY
FROM STATION
WHERE ID % 2 = 0;

/*
9.Find the difference between the total number of CITY entries in the table and
the number of distinct CITY entries in the table.
*/
SELECT count(city) - count(distinct city)
from station;

/*
10.Query the two cities in STATION with the shortest and longest CITY names, 
as well as their respective lengths (i.e.: number of characters in the name). 
If there is more than one smallest or largest city, choose the one that comes first when ordered alphabetically.
*/
(
SELECT city, length(city) as city_length
from station
order by city_length, city
limit 1
)
UNION
(
    SELECT city, length(city) as city_length
    from station
    order by city_length desc, city
    limit 1
)
;

/*
11.Query the list of CITY names starting with vowels (i.e., a, e, i, o, or u) 
from STATION. Your result cannot contain duplicates.
*/
SELECT distinct city 
from station
where lower(city) like 'a%'
or
lower(city) like 'e%'
or
lower(city) like 'i%'
or
lower(city) like 'o%'
or
lower(city) like 'u%';

/*
12.Query the list of CITY names ending with vowels (a, e, i, o, u) from STATION. Your result cannot contain duplicates.
*/
SELECT distinct city
from station
where lower(city) like '%a'
OR
lower(city) like '%e'
OR
lower(city) like '%i'
OR
lower(city) like '%o'
OR
lower(city) like '%u'
;

/*
13.Query the list of CITY names from STATION which have vowels (i.e., a, e, i, o, and u)
 as both their first and last characters. Your result cannot contain duplicates.
*/
SELECT DISTINCT CITY
FROM STATION
WHERE LOWER(SUBSTRING(CITY, 1, 1)) IN ('a','e','i','o','u')
  AND LOWER(SUBSTRING(CITY, -1, 1)) IN ('a','e','i','o','u');

/*
14.Query the list of CITY names from STATION that either do not start with vowels or do not end with vowels.
 Your result cannot contain duplicates.
*/
SELECT DISTINCT CITY
FROM STATION
WHERE LOWER(SUBSTRING(CITY, 1, 1)) NOT IN ('a','e','i','o','u')
  OR LOWER(SUBSTRING(CITY, -1, 1))  not IN ('a','e','i','o','u');


/*
15.Query the list of CITY names from STATION that do not start with vowels and
 do not end with vowels. Your result cannot contain duplicates.
*/
SELECT DISTINCT CITY
FROM STATION
WHERE LOWER(SUBSTRING(CITY, 1, 1)) NOT IN ('a','e','i','o','u')
  AND LOWER(SUBSTRING(CITY, -1, 1))  not IN ('a','e','i','o','u');


/*
16.Query the Name of any student in STUDENTS who scored higher than 75 Marks. 
Order your output by the last three characters of each name. If two or more students both 
have names ending in the same last three characters (i.e.: Bobby, Robby, etc.),
 secondary sort them by ascending ID.
*/ 
SELECT name from students
where marks > 75
order by substring(name,-3, 3), id;


/*
17.Write a query that prints a list of employee names
 (i.e.: the name attribute) from the Employee table in alphabetical order.
*/
SELECT name 
from employee
order by name ASC;


/*
18.Write a query that prints a list of employee names (i.e.: the name attribute)
 for employees in Employee having a salary greater than $2000 per month who have been employees
 for less than  months. Sort your result by ascending employee_id.
*/
SELECT name 
from employee
where salary > 2000 and months < 10;

/*
19.Query the total population of all cities in CITY where District is California
*/
select sum(population)
from city
where district = 'California';

/*
20.Query the average population of all cities in CITY where District is California
*/
select avg(population) from city
where district = 'California';

/*
21.Query the sum of the populations for all Japanese cities in CITY. The COUNTRYCODE for Japan is JPN.
*/
select sum(population) from city
where countrycode = 'JPN';

/*
22.Query the difference between the maximum and minimum populations in CITY.
*/
SELECT (SELECT max(Population)) - (SELECT min(Population))
from city;
