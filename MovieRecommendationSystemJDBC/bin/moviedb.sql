CREATE DATABASE moviedb;
USE moviedb;
CREATE TABLE movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    genre VARCHAR(50),
    rating DOUBLE
);
INSERT INTO movies (title, genre, rating) VALUES
('Inception', 'Action', 8.8),
('The Dark Knight', 'Action', 9.0),
('Interstellar', 'Sci-Fi', 8.6),
('The Hangover', 'Comedy', 7.7),
('The Godfather', 'Drama', 9.2),
('Forrest Gump', 'Drama', 8.8),
('Avengers: Endgame', 'Action', 8.4),
('Superbad', 'Comedy', 7.6),
('The Pursuit of Happyness', 'Drama', 8.0),
('Guardians of the Galaxy', 'Action', 8.0);
