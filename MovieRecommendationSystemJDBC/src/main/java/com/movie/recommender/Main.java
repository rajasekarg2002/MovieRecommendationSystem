package com.movie.recommender;

import com.movie.recommender.model.Movie;
import com.movie.recommender.model.User;
import com.movie.recommender.service.RecommendationEngine;

import java.util.List;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        RecommendationEngine engine = new RecommendationEngine();

        // Get user name
        System.out.print("Enter your name: ");
        String userName = sc.nextLine();
        User user = new User(userName);

        // Display top rated movies
        System.out.println("\n===== Welcome, " + user.getName() + " =====");
        System.out.println("Here are the Top Rated Movies:\n");
        engine.topRatedMovies().forEach(System.out::println);

        // Get favourite genre
        System.out.print("\nEnter your favorite genre (Action/Comedy/Drama/Sci-Fi): ");
        String genre = sc.nextLine();

        // Get and display recommendations
        List<Movie> recommendations = engine.recommendByGenre(genre);

        System.out.println("\n==============================================");
        System.out.println("Movie Recommendations for " + user.getName());
        System.out.println("Based on your favorite genre: " + genre);
        System.out.println("==============================================");

        if (recommendations.isEmpty()) {
            System.out.println("No movies found for the genre '" + genre + "'.");
        } else {
            recommendations.forEach(System.out::println);
        }

        sc.close();
    }
}
