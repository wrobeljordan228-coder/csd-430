<%--
============================================================================
Jordan Wrobel
11/30/2026
CSD-430 Module 8
Submitting updated movie fields to MySQL via InceptionRecord and displaying
the updated record in a table with field types in the table header.
"it worked up until submitting the edited changes. then it gave me a http 404 error page."
prompt. Gemini, Google, 30 November 2026,
https://gemini.google.com/app.
============================================================================
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:useBean id="movieBean" class="com.csd430.model.InceptionRecord" scope="page" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CSD 430 - Updated Movie Record</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <main>
        <h1>Updated Movie Record</h1>
        
        <%
//catching the data from update_form.jsp and storing the values into Strings

		    String idParam = request.getParameter("movieId");
            String title = request.getParameter("title");
            String director = request.getParameter("director");
            String yearParam = request.getParameter("releaseYear");
            String ratingParam = request.getParameter("rating");

            boolean updated = false;

//validating the form values, converting the strings into Java primitives, saving
//the changes to MySQL, and reloading the updated record into movieBean

            if (idParam != null && title != null && director != null && yearParam != null && ratingParam != null) {
                int movieId = Integer.parseInt(idParam);
                int releaseYear = Integer.parseInt(yearParam);
                double rating = Double.parseDouble(ratingParam);

                updated = movieBean.updateMovie(movieId, title, director, releaseYear, rating);
                if (updated) {
                    movieBean.loadMovieById(movieId);
                }
            }

            if (updated) {
        %>
            <p>The record was successfully updated in the <strong>jordanmoviesdata</strong> table.</p>

<!-- HTML code to have a data table display the updated movie record for the user -->

            <table>
                <thead>
                    <tr>
                        <th scope="col">movie_id (INT)</th>
                        <th scope="col">title (VARCHAR)</th>
                        <th scope="col">director (VARCHAR)</th>
                        <th scope="col">release_year (INT)</th>
                        <th scope="col">rating (DECIMAL)</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><%= movieBean.getMovieId() %></td>
                        <td><%= movieBean.getTitle() %></td>
                        <td><%= movieBean.getDirector() %></td>
                        <td><%= movieBean.getReleaseYear() %></td>
                        <td><%= movieBean.getRating() %></td>
                    </tr>
                </tbody>
            </table>
        <%
            } else {
        %>
            <p>Error: Unable to update the movie record. Please try again.</p>
        <%
            }
        %>

        <p>
            <a href="select_update_movie.jsp">Update Another Movie</a> |
            <a href="index.jsp">Back to Home</a>
        </p>
    </main>
</body>
</html>