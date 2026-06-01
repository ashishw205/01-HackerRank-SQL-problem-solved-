--  Query the following two values from the STATION table:
-- 1. The sum of all values in LAT_N rounded to a scale of 2 decimal places.
-- 2. The sum of all values in LONG_W rounded to a scale of 2 decimal places.
SELECT round(sum(LAT_N),2),
round(sum(LONG_W),2)
FROM STATION;


-- Query the sum of Northern Latitudes (LAT_N) from STATION having values greater than 38.7880 and
-- less than 137.2345. Truncate your answer to 4 decimal places.

SELECT TRUNCATE(SUM(LAT_N),4)
FROM STATION
WHERE LAT_N > 38.7880
    AND LAT_N < 137.2345;
    

-- Query the greatest value of the Northern Latitudes (LAT_N) from STATION that is less than 137.2345.
-- Truncate your answer to 4 decimal places.

SELECT TRUNCATE(MAX(LAT_N),4)
FROM STATION
WHERE LAT_N < 137.2345
;

-- Query the Western Longitude (LONG_W) for the largest Northern Latitude (LAT_N) in STATION that is
-- less than 137.2345. Round your answer to 4 decimal places.

SELECT ROUND(LONG_W, 4)
FROM STATION
WHERE LAT_N = (
    SELECT MAX(LAT_N)
    FROM STATION
    WHERE LAT_N < 137.2345
);


-- Query the Western Longitude (LONG_W)where the smallest Northern
-- Latitude (LAT_N) in STATION is greater than 38.7780. Round your answer to
-- 4 decimal places.

SELECT ROUND(LONG_W,4)
FROM STATION
WHERE LAT_N = (SELECT MIN(LAT_N)
FROM STATION
WHERE LAT_N>38.7780
);

-- Consider P1(a, b) and P2(c,d) to be two points on a 2D plane.
-- . a happens to equal the minimum value in Northern Latitude (LAT_N in
-- STATION).
-- . b happens to equal the minimum value in Western Longitude (LONG_W
-- in STATION).
-- . c happens to equal the maximum value in Northern Latitude (LAT_N in
-- STATION).
-- . d happens to equal the maximum value in Western Longitude (LONG_W
-- in STATION).
-- Query the Manhattan Distance between points P1 and P2 and round it to a
-- scale of 4 decimal places.

SELECT ROUND(
    ABS(MAX(LAT_N) - MIN(LAT_N)) +
    ABS(MAX(LONG_W) - MIN(LONG_W)),
    4
)
FROM STATION;


-- Consider P1(a, c) and P2(b,d) to be two points on a 2D plane where (a, b)
-- are the respective minimum and maximum values of Northern Latitude
-- (LAT_N) and (c, d) are the respective minimum and maximum values of
-- Western Longitude (LONG_W) in STATION.
-- Query the Euclidean Distance between points P1 and P2 and format your
-- answer to display 4 decimal digits.

SELECT round(
    SQRT(POWER(max(LAT_N) - MIN(LAT_N),2)+
    POWER(MAX(LONG_W) - MIN(LONG_W), 2) 
    ),4
)
FROM STATION;



-- A median is defined as a number separating the higher half of a data set
-- from the lower half. Query the median of the Northern Latitudes (LAT_N)
-- from STATION and round your answer to 4 decimal places.

SELECT ROUND(LAT_N, 4)
FROM (
    SELECT LAT_N,
           ROW_NUMBER() OVER (ORDER BY LAT_N) AS rn,
           COUNT(*) OVER () AS total_rows
    FROM STATION
) t
WHERE rn = CEIL(total_rows / 2);



-- Ketty gives Eve a task to generate a report containing three columns: Name,
-- Grade and Mark. Ketty doesn't want the NAMES of those students who
-- received a grade lower than 8. The report must be in descending order by
-- grade -- i.e. higher grades are entered first. If there is more than one student
-- with the same grade (8-10) assigned to them, order those particular students
-- by their name alphabetically. Finally, if the grade is lower than 8, use "NULL"
-- as their name and list them by their grades in descending order. If there is
-- more than one student with the same grade (1-7) assigned to them, order
-- those particular students by their marks in ascending order.
-- Write a query to help Eve.


SELECT
    CASE
        WHEN G.Grade < 8 THEN NULL
        ELSE S.Name
    END AS Name,
    G.Grade,
    S.Marks
FROM Students S
JOIN Grades G
    ON S.Marks BETWEEN G.Min_Mark AND G.Max_Mark
ORDER BY
    G.Grade DESC,
    CASE
        WHEN G.Grade >= 8 THEN S.Name
    END ASC,
    CASE
        WHEN G.Grade < 8 THEN S.Marks
    END ASC;
    
    

-- Julia just finished conducting a coding contest, and she needs your help
-- assembling the leaderboard! Write a query to print the respective hacker_id
-- and name of hackers who achieved full scores for more than one challenge.
-- Order your output in descending order by the total number of challenges in
-- which the hacker earned a full score. If more than one hacker received full
-- scores in same number of challenges, then sort them by ascending
-- hacker_id.

SELECT h.hacker_id,
       h.name
FROM Hackers h
JOIN Submissions s
    ON h.hacker_id = s.hacker_id
JOIN Challenges c
    ON s.challenge_id = c.challenge_id
JOIN Difficulty d
    ON c.difficulty_level = d.difficulty_level
WHERE s.score = d.score
GROUP BY h.hacker_id, h.name
HAVING COUNT(DISTINCT s.challenge_id) > 1
ORDER BY COUNT(DISTINCT s.challenge_id) DESC,
         h.hacker_id ASC;
         
         

-- Harry Potter and his friends are at Ollivander's with Ron, finally replacing
-- Charlie's old broken wand.
-- Hermione decides the best way to choose is by determining the minimum
-- number of gold galleons needed to buy each non-evil wand of high power
-- and age. Write a query to print the id, age, coins_needed, and power of the
-- wands that Ron's interested in, sorted in order of descending power. If more
-- than one wand has same power, sort the result in order of descending age.

SELECT w.id,
       wp.age,
       w.coins_needed,
       w.power
FROM Wands w
JOIN Wands_Property wp
    ON w.code = wp.code
WHERE wp.is_evil = 0
  AND w.coins_needed = (
        SELECT MIN(w1.coins_needed)
        FROM Wands w1
        JOIN Wands_Property wp1
            ON w1.code = wp1.code
        WHERE wp1.is_evil = 0
          AND w1.power = w.power
          AND wp1.age = wp.age
    )
ORDER BY w.power DESC,
         wp.age DESC;
	



-- Julia asked her students to create some coding challenges. Write a query to
-- print the hacker_id, name, and the total number of challenges created by
-- each student. Sort your results by the total number of challenges in
-- descending order. If more than one student created the same number of
-- challenges, then sort the result by hacker_id. If more than one student
-- created the same number of challenges and the count is less than the
-- maximum number of challenges created, then exclude those students from
-- the result.

SELECT h.hacker_id,
       h.name,
       COUNT(c.challenge_id) AS challenge_count
FROM Hackers h
JOIN Challenges c
    ON h.hacker_id = c.hacker_id
GROUP BY h.hacker_id, h.name
HAVING COUNT(c.challenge_id) = (
           SELECT MAX(challenge_count)
           FROM (
               SELECT COUNT(*) AS challenge_count
               FROM Challenges
               GROUP BY hacker_id
           ) x
       )
    OR COUNT(c.challenge_id) IN (
           SELECT challenge_count
           FROM (
               SELECT COUNT(*) AS challenge_count
               FROM Challenges
               GROUP BY hacker_id
           ) y
           GROUP BY challenge_count
           HAVING COUNT(*) = 1
       )
ORDER BY challenge_count DESC,
         h.hacker_id ASC;
         
         
         
         
-- You did such a great job helping Julia with her last coding contest challenge
-- that she wants you to work on this one, too!
-- The total score of a hacker is the sum of their maximum scores for all of the
-- challenges. Write a query to print the hacker_id, name, and total score of the
-- hackers ordered by the descending score. If more than one hacker achieved
-- the same total score, then sort the result by ascending hacker_id. Exclude all
-- hackers with a total score of 0 from your result.


SELECT h.hacker_id,
       h.name,
       SUM(ms.max_score) AS total_score
FROM Hackers h
JOIN (
    SELECT hacker_id,
           challenge_id,
           MAX(score) AS max_score
    FROM Submissions
    GROUP BY hacker_id, challenge_id
) ms
ON h.hacker_id = ms.hacker_id
GROUP BY h.hacker_id, h.name
HAVING SUM(ms.max_score) > 0
ORDER BY total_score DESC,
         h.hacker_id ASC;
    



