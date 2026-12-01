<%--
============================================================================
Jordan Wrobel
11/30/2026
CSD-430 Module 8
Displaying the selected movie_id in a non-updatable format and loading the
remaining fields into HTML input tags for editing.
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
    <title>CSD 430 - Edit Movie Details</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <main>
        <h1>Edit Movie Record</h1>

        <%
//Scriptlet to capture the movieId from the dropdown and queries MySQL
            String idParam = request.getParameter("movieId");
            boolean loaded = false;

            if (idParam != null && !idParam.isEmpty()) {
                int movieId = Integer.parseInt(idParam);
                loaded = movieBean.loadMovieById(movieId);
            }

            if (loaded) {
        %>
<!-- HTML code to build the edit interface for the movie record and sending the user's changes to update_movie.jsp -->
	<form action="update_movie.jsp" method="POST">
                <div>
                    <p><strong>Movie ID (Primary Key):</strong> <%= movieBean.getMovieId() %></p>
                    <input type="hidden" name="movieId" value="<%= movieBean.getMovieId() %>">
                </div>

                <div>
                    <label for="title">Movie Title:</label>
                    <input type="text" id="title" name="title" value="<%= movieBean.getTitle() %>" required>
                </div>

                <div>
                    <label for="director">Director:</label>
                    <input type="text" id="director" name="director" value="<%= movieBean.getDirector() %>" required>
                </div>

                <div>
                    <label for="releaseYear">Release Year:</label>
                    <input type="number" id="releaseYear" name="releaseYear" value="<%= movieBean.getReleaseYear() %>" required>
                </div>

                <div>
                    <label for="rating">Rating (0.0 - 10.0):</label>
                    <input type="number" step="0.1" min="0" max="10" id="rating" name="rating" value="<%= movieBean.getRating() %>" required>
                </div>

                <button type="submit">Save Updates</button>
        		</form>
        <%
            } else {
        %>
            <p>Error: Could not load the selected movie record.</p>
        <%
            }
        %>

        <p><a href="select_update_movie.jsp">Select a Different Movie</a> | <a href="index.jsp">Back to Home</a></p>
    </main>
</body>
</html>