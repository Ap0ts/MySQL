
SELECT * FROM country;
SELECT * FROM city;
SELECT * FROM countrylanguage;


How many countries became independent in the twentieth century?

/* Using COUNT(*) to provide the number of countries in the COUNTRY data table
20th CENTURY: year 1901-2000 
Use numCountries as placeholder for the count */


SELECT COUNT(*) as numCountries
FROM country
WHERE indepYear = 1901;

How many people in the world are expected to live for 75 years or more?

/* 
Table Using: COUNTRY
COLUMN FOCUS: Population, LifeExpectancy
Placeholder name for total people living 75 years or more: totalLiving
Function: SUM
*/

SELECT SUM(Population) AS totalLiving
FROM country 
WHERE LifeExpectancy >=75;


List the 10 most populated countries in the world with their populations as a
percentage of the world population. [Hint: You can first find the population for the world
and then use it for percentage for countries, so something like: select
Population/5000000000 from Country ....]

/* 
Table Using: country
COLUMN FOCUS: name, population
Placeholder name for percentage: Percentage
Function: SUM, LIMIT, and ROUND
*/

SELECT 
    Name, Population,
    ROUND(Population / (SELECT SUM(Population) FROM country) * 100, 2) AS Percent
FROM country
ORDER BY Population DESC
LIMIT 10;

List the top 10 countries with the highest population density. [Hint: For population
density, you can try something like: select Population/SurfaceArea from Country
where....]

/* 
Table Using: country
COLUMN FOCUS: name, population, surface area
Placeholder: Density
Function: DESC
*/

SELECT 
    Name,
    Population,
    SurfaceArea,
    ROUND(Population / SurfaceArea, 2) AS Density
FROM country
WHERE SurfaceArea > 0
ORDER BY Density DESC
LIMIT 10;

How many countries are there in each “Region” ? Write a SQL query that produces a
list of regions with a column for country counts for each region and order the count
descending.

/* 
Table Using: country
COLUMN FOCUS: region, Name
Placeholder: countryCount
Function: DESC
*/

SELECT 
    Region,
    COUNT(Name) AS CountryCount
FROM country
GROUP BY Region
ORDER BY CountryCount DESC;

What countries have more than 10 languages represented? Write a SQL query,
using the "HAVING" clause, that produces the list of countries that have greater than 10
languages. Group by "CountryCode" and order by language count descending.

/* 
Table Using: countryLanguage
COLUMN FOCUS: countrycode, language
Function: JOIN, GROUP BY
*/

*had help with this one, initially it would have been BLANK*

SELECT 
    c.Name AS Country,
    COUNT(cl.Language) AS LanguageCount
FROM countrylanguage AS cl
JOIN country AS c ON cl.CountryCode = c.Code
GROUP BY c.Code
HAVING COUNT(cl.Language) > 10
ORDER BY LanguageCount DESC;
