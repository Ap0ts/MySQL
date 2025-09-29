CREATE TABLE pets (
    pet_id INT PRIMARY KEY,
    name VARCHAR(36),
    species VARCHAR(36),
    age INT
);

INSERT INTO pets (pet_id, name, species, age) VALUES
(1, 'Ollie', 'Bunny', 3),
(2, 'Bogart', 'Dog', 5),
(3, 'Toby', 'Dog', 2),
(4, 'Alfie', 'Bunny', 1),
(5, 'Shiv', 'Cat', 3),
(6, 'Percy', 'Cat', 5),
(7, 'Benito', 'Dog', 2),
(8, 'Goldie', 'Fish', 1),
(9, 'Charlie', 'Dog', 2),
(10, 'Birdie', 'Fish', 1);

-- Displays all of table
SELECT * FROM pets 

-- Displays all older pets
WHERE age > 4;

-- Displays all dogs
SELECT species,
    COUNT(*) AS totalDogs
FROM pets
WHERE species = 'Dog'

-- Updating age of pet name 'Bogart' to age 4
UPDATE pets
SET age = 4
WHERE name = 'Bogart';

-- Delete all pets that are older than 5
DELETE FROM pets
WHERE age > 5;

-- Finding Avg age of all Cats
SELECT AVG(age) AS avgCatAge
FROM pets
WHERE species = 'Cat';

-- List all pets sorted by age in desc order
SELECT *
FROM pets
ORDER BY age DESC;

/*
git add pets.sql
git commit -m "commit"
git push origin main
*/