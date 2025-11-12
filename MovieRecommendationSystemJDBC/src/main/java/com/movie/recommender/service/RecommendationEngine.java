package com.movie.recommender.service;

import com.movie.recommender.dao.MovieDAO;
import com.movie.recommender.model.Movie;
import java.util.*;

public class RecommendationEngine {
    private MovieDAO dao;

    public RecommendationEngine() {
        dao = new MovieDAO();
    }

    // Get top-rated movies
    public List<Movie> topRatedMovies() {
        List<Movie> allMovies = dao.getAllMovies();
        allMovies.sort((m1, m2) -> Double.compare(m2.getRating(), m1.getRating()));
        return allMovies.subList(0, Math.min(5, allMovies.size()));
    }

    // Recommend movies by genre
    public List<Movie> recommendByGenre(String genre) {
        List<Movie> allMovies = dao.getAllMovies();

        if (allMovies == null || allMovies.isEmpty()) {
            return new ArrayList<>(); // ✅ Never return null
        }

        List<Movie> filtered = new ArrayList<>();
        for (Movie m : allMovies) {
            if (m.getGenre().equalsIgnoreCase(genre)) {
                filtered.add(m);
            }
        }

        return filtered;
    }
}
