# World Life Expectancy Project (Data Cleaning)

SELECT * 
FROM world_life_expectancy;

SELECT Country, Year, concat(Country, Year), count(concat(Country, Year)) 
FROM world_life_expectancy
group by Country, Year, concat(Country, Year) #Duplicate
Having count(concat(Country, Year)) > 1; #Duplicate_Filtering

SELECT *
From(
	Select Row_ID, 
	concat(Country, Year),
	ROW_NUMBER() OVER(PARTITION By  concat(Country, Year) ORDER BY  concat(Country, Year)) as ROW_Num
	FROM world_life_expectancy) AS Row_table
WHERE ROW_Num > 1; #Filtering_duplicate_with_repeatedrownum


SET SQL_SAFE_UPDATES = 0;

DELETE FROM  world_life_expectancy
WHERE 
	Row_ID IN (
    SELECT Row_ID
From (
	Select Row_ID, 
	concat(Country, Year),
	ROW_NUMBER() OVER(PARTITION By  concat(Country, Year) ORDER BY  concat(Country, Year)) as ROW_Num
	FROM world_life_expectancy) AS Row_table
WHERE ROW_Num > 1
)
; #get_rid_of_repeatation


SELECT * 
FROM world_life_expectancy
where Status = '';

SELECT distinct(Status)
FROM world_life_expectancy
where Status <> '';


SELECT distinct(Country)
FROM world_life_expectancy
where Status = 'Developing';

UPDATE world_life_expectancy t1
JOIN world_life_expectancy t2
	ON t1.Country = t2.Country
SET t1.Status = 'Developing'
WHERE t1.status = ''
AND t2.status <> ''
AND t2.Status = 'Developing';


SELECT * 
FROM world_life_expectancy
where Country = 'United States of America';


UPDATE world_life_expectancy t1
JOIN world_life_expectancy t2
	ON t1.Country = t2.Country
SET t1.Status = 'Developed'
WHERE t1.status = ''
AND t2.status <> ''
AND t2.Status = 'Developed';


SELECT * 
FROM world_life_expectancy
where Status IS NULL;


SELECT * 
FROM world_life_expectancy
#where `Life expectancy` = ''
;


SELECT Country, Year, `Life expectancy`
FROM world_life_expectancy
where `Life expectancy` = ''
;


SELECT t1.Country, t1.Year, t1.`Life expectancy`, t2.Country, t2.Year, t2.`Life expectancy`
FROM world_life_expectancy t1
JOIN world_life_expectancy t2
	ON t1.Country = t2.Country
    AND t1.Year = t2.Year - 1

;


SELECT t1.Country, t1.Year, t1.`Life expectancy`, 
t2.Country, t2.Year, t2.`Life expectancy`, 
t3.Country, t3.Year, t3.`Life expectancy`,
ROUND((t2.`Life expectancy` + t3.`Life expectancy`)/2,1)
FROM world_life_expectancy t1
JOIN world_life_expectancy t2
	ON t1.Country = t2.Country
    AND t1.Year = t2.Year - 1

JOIN world_life_expectancy t3
	ON t1.Country = t3.Country
    AND t1.Year = t3.Year + 1
WHERE t1.`Life expectancy` = ''
;


UPDATE world_life_expectancy t1
JOIN world_life_expectancy t2
	ON t1.Country = t2.Country
    AND t1.Year = t2.Year - 1

JOIN world_life_expectancy t3
	ON t1.Country = t3.Country
    AND t1.Year = t3.Year + 1

SET t1.`Life expectancy` = ROUND((t2.`Life expectancy` + t3.`Life expectancy`)/2,1)
WHERE t1.`Life expectancy` = ''
;

SELECT *
FROM world_life_expectancy
#where `Life expectancy` = ''
;


SET SQL_SAFE_UPDATES = 1;


# EDA_Part


SELECT *
FROM world_life_expectancy
;

SELECT Country, Min(`Life expectancy`), Max(`Life expectancy`),
Round(Max(`Life expectancy`) - Min(`Life expectancy`), 1) AS Life_Expectancy_Range
FROM world_life_expectancy
Group By Country
Having Min(`Life expectancy`) <> 0 and  Max(`Life expectancy`) <> 0 # Individual_expectancy_range
order by Life_Expectancy_Range Asc
;


SELECT Year, ROUND(AVG(`Life expectancy`),2) # Increased_expectancy_as_a_whole
From world_life_expectancy
WHERE `Life expectancy` > 0
GROUP By Year
Order By Year
;

#Comparing_with_GDP
SELECT *
FROM world_life_expectancy
;

SELECT Country, ROUND(AVG(`Life expectancy`),1) AS Life_Exp, ROUND(AVG(GDP),2) As GDP
FROM world_life_expectancy
Group By Country
#Order By Life_Exp Asc
HAVING Life_Exp > 0
AND GDP > 0
Order By GDP Desc
;


SELECT 
SUM(CASE
	When GDP >= 1500 THEN 1
	ELSE 0
END) High_GDP_Count
FROM world_life_expectancy
WHERE `Life expectancy` > 0 AND GDP > 0
;


SELECT 
SUM(CASE When GDP >= 1500 THEN 1 ELSE 0 END) High_GDP_Count,
AVG(CASE When GDP >= 1500 THEN `Life expectancy` ELSE NULL END) High_GDP_Life_Exp
FROM world_life_expectancy
WHERE `Life expectancy` > 0 AND GDP > 0
;

#Having_10_years_Gap_between_low_and_High_GDP
SELECT 
SUM(CASE When GDP >= 1500 THEN 1 ELSE 0 END) High_GDP_Count,
AVG(CASE When GDP >= 1500 THEN `Life expectancy` ELSE NULL END) High_GDP_Life_Exp,
SUM(CASE When GDP < 1500 THEN 1 ELSE 0 END) Low_GDP_Count,
AVG(CASE When GDP < 1500 THEN `Life expectancy` ELSE NULL END) Low_GDP_Life_Exp
FROM world_life_expectancy
WHERE `Life expectancy` > 0 AND GDP > 0
;

#Checking_with_status_count
SELECT Status, ROUND(AVG(`Life expectancy`),1)
FROM world_life_expectancy
WHERE `Life expectancy` > 0
GROUP BY Status
;

SELECT Status, COUNT(DISTINCT Country), ROUND(AVG(`Life expectancy`),1)
FROM world_life_expectancy
WHERE `Life expectancy` > 0
GROUP BY Status
;

#Comparing_with_BMI
SELECT Country, ROUND(AVG(`Life expectancy`),1) AS Life_Exp, ROUND(AVG(BMI),2) As BMI
FROM world_life_expectancy
Group By Country
#Order By Life_Exp Asc
HAVING Life_Exp > 0
AND BMI > 0
Order By BMI Asc
;

#Comparing_Adult_Mortality(Rolling_Total)
SELECT Country,
Year,
`Life expectancy`,
`Adult Mortality`,
SUM(`Adult Mortality`) OVER(PARTITION BY Country ORDER BY YEAR) AS Rolling_Total
FROM world_life_expectancy;