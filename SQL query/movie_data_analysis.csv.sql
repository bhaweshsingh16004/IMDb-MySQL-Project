SHOW DATABASES;
USE movie_analysis;
CREATE TABLE IF NOT EXISTS movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    genre VARCHAR(100),
    release_year INT,
    rating DECIMAL(3,1),
    revenue DECIMAL(10,2),
    runtime INT
);
INSERT INTO movies (title, genre, release_year, rating, revenue, runtime) VALUES
('Inception', 'Action', 2010, 8.8, 829.89, 148),
('The Godfather', 'Crime', 1972, 9.2, 134.97, 175),
('The Dark Knight', 'Action', 2008, 9.0, 1004.56, 152),
('Interstellar', 'Sci-Fi', 2014, 8.6, 677.47, 169),
('Pulp Fiction', 'Crime', 1994, 8.9, 213.9, 154);
SELECT * FROM movies;
DESCRIBE movies;
SELECT COUNT(*) AS total_movies
FROM movies;
SELECT AVG(rating) AS average_rating
FROM movies;
SELECT title, rating
FROM movies
ORDER BY rating DESC
LIMIT 1;
SELECT genre, COUNT(*) AS movie_count
FROM movies
GROUP BY genre
ORDER BY movie_count DESC;
SELECT title, revenue
FROM movies
ORDER BY revenue DESC
LIMIT 5;
SELECT genre, AVG(revenue) AS avg_revenue
FROM movies
GROUP BY genre
ORDER BY avg_revenue DESC;
SELECT release_year, COUNT(*) AS movies_released
FROM movies
GROUP BY release_year
ORDER BY release_year;
SELECT release_year, COUNT(*) AS movies_released
FROM movies
GROUP BY release_year
ORDER BY release_year;
SELECT AVG(runtime) AS avg_runtime
FROM movies;
