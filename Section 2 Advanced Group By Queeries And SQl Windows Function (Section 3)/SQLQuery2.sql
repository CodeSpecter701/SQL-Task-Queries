create database Tut
---Exercise 4: Organize Runners Into Groups----
use Tut


create table runners(
runner_id int,
name varchar(50),
main_distance varchar(50)
);


INSERT INTO runners (runner_id, name, main_distance)
VALUES
(1, 'Aria', '5K'),
(2, 'Logan', '5K'),
(3, 'Mila', '10K'),
(4, 'Jackson', '5K'),
(5, 'Zoe', '10K'),
(6, 'Lucas', '5K'),
(7, 'Harper', 'Marathon'),
(8, 'Elijah', '10K'),
(9, 'Layla', '10K');


SELECT 
    main_distance,
    COUNT(*) AS runners_number
FROM runners
GROUP BY main_distance
HAVING COUNT(*) > 3;



------Exercise 5: How Many Runners Participate in Each Event-------


create table events (
    event_id INT,
    event_name VARCHAR(50)
);


INSERT INTO events (event_id, event_name)
VALUES
(1, '5K'),
(2, '10K'),
(3, 'Marathon'),
(4, 'Half Marathon');



SELECT 
    e.event_name,
    COUNT(r.runner_id) AS runner_count
FROM events e
LEFT JOIN runners r
    ON e.event_name = r.main_distance
GROUP BY e.event_name
ORDER BY e.event_name;



----Exercise 6: Group Runners by Main Distance and Age---


ALTER TABLE runners ADD age INT;
UPDATE runners
SET age = CASE runner_id
    WHEN 1 THEN 19
    WHEN 2 THEN 31
    WHEN 3 THEN 27
    WHEN 4 THEN 45
    WHEN 5 THEN 52
    WHEN 6 THEN 24
    WHEN 7 THEN 49
    WHEN 8 THEN 21
    WHEN 9 THEN 36
END;


SELECT
    main_distance,
    SUM(CASE WHEN age < 20 THEN 1 ELSE 0 END) AS under_20,
    SUM(CASE WHEN age BETWEEN 20 AND 29 THEN 1 ELSE 0 END) AS age_20_29,
    SUM(CASE WHEN age BETWEEN 30 AND 39 THEN 1 ELSE 0 END) AS age_30_39,
    SUM(CASE WHEN age BETWEEN 40 AND 49 THEN 1 ELSE 0 END) AS age_40_49,
    SUM(CASE WHEN age >= 50 THEN 1 ELSE 0 END) AS over_50
FROM runners
GROUP BY main_distance
ORDER BY main_distance;



---SQL Windows Functions---
---For Windows Functions We Will Perform The Task base on the data we have---

--We have runners data now we will rank every runner by their age
SELECT
    runner_id,
    name,
    main_distance,
    age,
    RANK() OVER (PARTITION BY main_distance ORDER BY age DESC) AS age_rank
FROM runners;


---Now Further Moveing Now We Will find Average Age per Distance with group by---
SELECT
    runner_id,
    name,
    main_distance AS distance,
    age,
    AVG(age) OVER (PARTITION BY main_distance) AS avg_age_per_distance
FROM runners;








