CREATE TABLE movies (
    movie_id INT NULL,
    title VARCHAR(255) NULL,
    budget BIGINT NULL
);

CREATE TABLE credits (
    credit_id INT NULL,
    movie_id INT NULL,
    person_name VARCHAR(255) NULL,
    role_type VARCHAR(100) NULL,
    character_name VARCHAR(255) NULL,
    department VARCHAR(100) NULL,
    gender VARCHAR(50) NULL,
    nationality VARCHAR(100) NULL,
    salary BIGINT NULL,
    credit_order INT NULL
);

CREATE TABLE ratings (
    user_id INT NULL,
    movie_id INT NULL,
    rating FLOAT NULL
);

SELECT movie_id
FROM ratings;

SELECT m.title, r.rating
FROM movies m
INNER JOIN ratings r ON m.movie_id = r.movie_id;

SELECT DISTINCT m.title, m.budget
FROM movies m
INNER JOIN ratings r ON m.movie_id = r.movie_id;

SELECT DISTINCT m.movie_id, m.title, m.budget
FROM movies m
INNER JOIN credits c ON m.movie_id = c.movie_id;

SELECT m.title, r.rating
FROM movies m
LEFT JOIN ratings r ON m.movie_id = r.movie_id;

SELECT m.movie_id, m.title, m.budget
FROM movies m
LEFT JOIN ratings r ON m.movie_id = r.movie_id
WHERE r.movie_id IS NULL;

SELECT m.title, AVG(r.rating) AS avg_rating
FROM movies m
LEFT JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title;

SELECT m.movie_id AS movie_id_from_movies, r.movie_id AS movie_id_from_ratings
FROM movies m
FULL OUTER JOIN ratings r ON m.movie_id = r.movie_id;

SELECT m.movie_id, m.title, 'In Movies but not in Ratings' AS status
FROM movies m
LEFT JOIN ratings r ON m.movie_id = r.movie_id
WHERE r.movie_id IS NULL
UNION ALL
SELECT DISTINCT r.movie_id, NULL AS title, 'In Ratings but not in Movies' AS status
FROM ratings r
LEFT JOIN movies m ON r.movie_id = m.movie_id
WHERE m.movie_id IS NULL;

SELECT movie_id FROM movies
UNION
SELECT movie_id FROM ratings;

SELECT movie_id FROM movies
UNION ALL
SELECT movie_id FROM ratings;

SELECT CAST(title AS VARCHAR(255)) AS combined_column
FROM movies
UNION ALL
SELECT CAST(user_id AS VARCHAR(255)) AS combined_column
FROM ratings;

SELECT m.movie_id, m.title, COUNT(DISTINCT r.user_id) AS users_count
FROM movies m
INNER JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title
HAVING COUNT(DISTINCT r.user_id) > 10;

SELECT m.movie_id, m.title, AVG(r.rating) AS avg_rating
FROM movies m
INNER JOIN ratings r ON m.movie_id = r.movie_id
GROUP BY m.movie_id, m.title
HAVING AVG(r.rating) > (SELECT AVG(rating) FROM ratings);

SELECT DISTINCT c.movie_id, m.title
FROM credits c
LEFT JOIN movies m ON c.movie_id = m.movie_id
LEFT JOIN ratings r ON c.movie_id = r.movie_id
WHERE r.movie_id IS NULL;