CREATE TABLE pets (
    pet_id INT PRIMARY KEY,
    name VARCHAR(36),
    species VARCHAR(36),
    age INT
);

INSERT INTO pets (pet_id, name, species, age) VALUES
(1, 'Fluffy', 'Cat',   3),
(2, 'Max',    'Dog',   5),
(3, 'Sammy',  'Parrot',2),
(4, 'Goldie', 'Fish',  1),