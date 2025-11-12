-- Create database and select it
CREATE DATABASE IF NOT EXISTS moviedb;
USE moviedb;

-- Create table
CREATE TABLE IF NOT EXISTS movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    genre VARCHAR(50),
    rating DOUBLE
);

-- Insert movies
INSERT INTO movies (title, genre, rating) VALUES
-- Action
('Inception', 'Action', 8.8),
('The Dark Knight', 'Action', 9.0),
('Avengers: Endgame', 'Action', 8.4),
('Guardians of the Galaxy', 'Action', 8.0),
('John Wick', 'Action', 7.4),
('Mad Max: Fury Road', 'Action', 8.1),
('Gladiator', 'Action', 8.5),
('Black Panther', 'Action', 7.3),
('The Batman', 'Action', 8.2),
('Top Gun: Maverick', 'Action', 8.4),

-- Comedy
('The Hangover', 'Comedy', 7.7),
('Superbad', 'Comedy', 7.6),
('Jumanji: Welcome to the Jungle', 'Comedy', 6.9),
('The Mask', 'Comedy', 7.0),
('Deadpool', 'Comedy', 8.0),
('21 Jump Street', 'Comedy', 7.2),
('Home Alone', 'Comedy', 7.6),
('The Dictator', 'Comedy', 6.4),
('Central Intelligence', 'Comedy', 6.5),
('Yes Man', 'Comedy', 6.8),

-- Drama
('The Godfather', 'Drama', 9.2),
('Forrest Gump', 'Drama', 8.8),
('The Shawshank Redemption', 'Drama', 9.3),
('The Pursuit of Happyness', 'Drama', 8.0),
('The Green Mile', 'Drama', 8.6),
('A Beautiful Mind', 'Drama', 8.2),
('The Social Network', 'Drama', 7.7),
('Joker', 'Drama', 8.4),
('Whiplash', 'Drama', 8.5),
('Fight Club', 'Drama', 8.8),

-- Sci-Fi
('Interstellar', 'Sci-Fi', 8.6),
('Avatar', 'Sci-Fi', 7.9),
('The Matrix', 'Sci-Fi', 8.7),
('Blade Runner 2049', 'Sci-Fi', 8.0),
('Dune', 'Sci-Fi', 8.1),
('Tenet', 'Sci-Fi', 7.4),
('Edge of Tomorrow', 'Sci-Fi', 7.9),
('Iron Man', 'Sci-Fi', 7.9),
('Transformers', 'Sci-Fi', 7.1),
('Ready Player One', 'Sci-Fi', 7.5),

-- Horror
('The Conjuring', 'Horror', 7.5),
('IT', 'Horror', 7.3),
('Get Out', 'Horror', 7.8),
('A Quiet Place', 'Horror', 7.5),
('Annabelle', 'Horror', 6.6),
('Hereditary', 'Horror', 7.4),
('Insidious', 'Horror', 6.9),
('The Nun', 'Horror', 5.3),

-- Romance
('Titanic', 'Romance', 7.9),
('La La Land', 'Romance', 8.0),
('The Notebook', 'Romance', 7.8),
('Me Before You', 'Romance', 7.4),
('Crazy Rich Asians', 'Romance', 7.0),
('Pride and Prejudice', 'Romance', 8.1),
('To All the Boys I’ve Loved Before', 'Romance', 7.0);

-- Check inserted movies
SELECT COUNT(*) AS total_movies FROM movies;
