CREATE DATABASE f1_analytics;

USE f1_analytics;

SELECT * FROM f1_races;

SELECT COUNT(*) AS Total_Races
FROM f1_races;

SELECT MIN(Season) AS First_Season,
       MAX(Season) AS Last_Season
FROM f1_races;

SELECT Season,
       COUNT(*) AS Wins
FROM f1_races
WHERE `Finishing Position` = 1
GROUP BY Season
ORDER BY Season;

SELECT Season,
       COUNT(*) AS Podiums
FROM f1_races
WHERE `Finishing Position` <= 3
GROUP BY Season
ORDER BY Podiums DESC;

SELECT Team,
       COUNT(*) AS Total_Races,
       SUM(CASE WHEN `Finishing Position`=1 THEN 1 ELSE 0 END) AS Wins
FROM f1_races
GROUP BY Team;

SELECT AVG(`Grid Position`) AS Avg_Grid
FROM f1_races;

SELECT AVG(`Finishing Position`) AS Avg_Finish
FROM f1_races;

SELECT Circuit,
       COUNT(*) AS Wins
FROM f1_races
WHERE `Finishing Position`=1
GROUP BY Circuit
ORDER BY Wins DESC;

SELECT Country,
       COUNT(*) AS Wins
FROM f1_races
WHERE `Finishing Position`=1
GROUP BY Country
ORDER BY Wins DESC;

SELECT `Fastest Lap`,
       COUNT(*) AS Total
FROM f1_races
GROUP BY `Fastest Lap`;

SELECT `Pole Position Driver`,
       COUNT(*) AS Poles
FROM f1_races
GROUP BY `Pole Position Driver`
ORDER BY Poles DESC;

SELECT
AVG(`Grid Position`-`Finishing Position`) AS Avg_Position_Gain
FROM f1_races;

SELECT `Winner Team`,
COUNT(*) AS Victories
FROM f1_races
GROUP BY `Winner Team`
ORDER BY Victories DESC;

SELECT Circuit,
COUNT(*) AS Total_Races
FROM f1_races
GROUP BY Circuit
ORDER BY Total_Races DESC;

SELECT
COUNT(*) AS Hamilton_Wins
FROM f1_races
WHERE `Race Winner`='Lewis Hamilton';