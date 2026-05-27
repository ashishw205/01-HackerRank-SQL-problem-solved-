/*
1.Samantha was tasked with calculating the average monthly salaries for all employees in the EMPLOYEES table, 
but did not realize her keyboard's key was broken until after completing the calculation.
 She wants your help finding the difference between her miscalculation (using salaries with any zeros removed), 
 and the actual average salary.
 Write a query calculating the amount of error (i.e .: actual - miscalculated average monthly salaries), and round it up to the next integer.
*/
SELECT CEIL(AVG(Salary) - AVG(CAST(REPLACE(Salary, '0', '') AS UNSIGNED))) AS error
FROM EMPLOYEES;


/*
2. 1. Query an alphabetically ordered list of all names in OCCUPATIONS, immediately followed by the first letter of each profession as a parenthetical
   2. Query the number of ocurrences of each occupation in OCCUPATIONS. Sort the occurrences in ascending order  
*/
select concat(name,'(',left(Occupation,1),')')
from OCCUPATIONS
order by name;
select concat(
    'There are a total of',' ',count(Occupation),' ',lower(Occupation),'s.'
)
from OCCUPATIONS
group by Occupation
order by count(Occupation);


/*
3. Pivot the Occupation column in OCCUPATIONS so that each Name is sorted alphabetically 
and displayed underneath its corresponding Occupation. The output should consist of four columns (Doctor, Professor, Singer, and Actor) 
in that specific order, with their respective names listed alphabetically under each column.
Note: Print NULL when there are no more names corresponding to an occupation.
*/
SELECT
    MAX(CASE WHEN Occupation = 'Doctor' THEN Name END) AS Doctor,
    MAX(CASE WHEN Occupation = 'Professor' THEN Name END) AS Professor,
    MAX(CASE WHEN Occupation = 'Singer' THEN Name END) AS Singer,
    MAX(CASE WHEN Occupation = 'Actor' THEN Name END) AS Actor
FROM (
    SELECT 
        Name,
        Occupation,
        ROW_NUMBER() OVER (PARTITION BY Occupation ORDER BY Name) AS rn
    FROM OCCUPATIONS
) t
GROUP BY rn
ORDER BY rn;

/*
4.
*/

/*
1.
*/

/*
1.
*/

/*
1.
*/

/*
1.
*/

/*
1.
*/

/*
1.
*/

/*
1.
*/

/*
1.
*/


/*
1.
*/

/*
1.
*/

/*
1.
*/


/*
1.
*/


/*
1.
*/

/*
1.
*/

/*
1.
*/

/*
1.
*/

/*
1.
*/

/*
1.
*/

/*
1.
*/

/*
1.
*/


/*
1.
*/


/*
1.
*/


/*
1.
*/


/*
1.
*/