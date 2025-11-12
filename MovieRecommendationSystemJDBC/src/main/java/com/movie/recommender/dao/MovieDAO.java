package com.movie.recommender.dao;

import java.io.InputStream;
import java.sql.*;
import java.util.*;
import com.movie.recommender.model.Movie;

public class MovieDAO {
    private Connection connection;

    public MovieDAO() {
        try {
            Properties props = new Properties();
            InputStream input = getClass().getClassLoader().getResourceAsStream("db.properties");

            if (input == null) {
                System.out.println("❌ Unable to find db.properties");
                return;
            }

            props.load(input);

            String url = props.getProperty("db.url");
            String user = props.getProperty("db.username");
            String pass = props.getProperty("db.password");

            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to DB
            connection = DriverManager.getConnection(url, user, pass);
            System.out.println("✅ Database connected successfully.");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Movie> getAllMovies() {
        List<Movie> movies = new ArrayList<>();
        String sql = "SELECT * FROM movies";

        if (connection == null) {
            System.out.println("❌ Database connection not initialized.");
            return movies;
        }

        try (PreparedStatement stmt = connection.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                movies.add(new Movie(
                        rs.getInt("id"),
                        rs.getString("title"),
                        rs.getString("genre"),
                        rs.getDouble("rating")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return movies;
    }

	public List<Movie> getMoviesByGenre(String genre) {
		// TODO Auto-generated method stub
		return null;
	}
}
