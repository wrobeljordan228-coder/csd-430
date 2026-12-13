<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.csd430.model.InceptionRecord" %>
<%--
    Jordan Wrobel
    12/11/2026
    CSD-430 Module 9 (Project Part 4)
    JSP page displaying all the records from jordanmoviesdata in a 5-field HTML table
    with a dropdown form of primary keys (movie_id) for deleting records.
    "alright well this is what it looks like when i click run on server on the module9_form.jsp 
    file. you can see the movie ids or primary keys are not 1, 2, 3...
    they start at 13, 14, 15... is that okay do you think? or should i fix it somehow?" prompt.
    Gemini, Google, 12 December 2027, https://gemini.google.com/app.
--%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CSD 430 Project Part 4 - Delete Movie Records</title>
<!-- CSS styling -->
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; line-height: 1.5; }
        table { border-collapse: collapse; width: 100%; margin: 16px 0 24px 0; }
        th, td { border: 1px solid black; padding: 10px 12px; text-align: left; }
        th { background-color: lightgray; }
        .desc-box { background-color: whitesmoke; border-left: 4px solid black; padding: 12px 16px; margin-bottom: 20px; }
    </style>
</head>
<body>
    <h1>CSD 430 Project Part 4: Movie Database Record Deletion</h1>
<!-- Database purpose and field descriptions -->
    <div class="desc-box">
        <h2>Overall Data Description</h2>
        <p>
            This application manages records stored in the <strong>jordanmoviesdata</strong> table in the
            <strong>CSD430</strong> MySQL database. Each record represents a film entry centered around
            the film <em>Inception</em> and related cinema data with five attributes.
        </p>
        <h3>Field and Record Descriptions</h3>
        <ul>
            <li><strong>Movie ID (movie_id):</strong> Auto-incremented integer primary key uniquely identifying each movie record.</li>
            <li><strong>Title (title):</strong> Official release title of the film.</li>
            <li><strong>Director (director):</strong> Lead director credited for the film.</li>
            <li><strong>Release Year (release_year):</strong> Four-digit theatrical release year.</li>
            <li><strong>Rating (rating):</strong> Audience and critic score on a 10-point decimal scale.</li>
        </ul>
    </div>
<%--Instantiate the JavaBean and fetch all movie records and primary keys from MySQL --%>
    <%
        InceptionRecord movieBean = new InceptionRecord();
        List<InceptionRecord> movieList = movieBean.getAllMovies();
        List<Integer> movieIds = movieBean.getMovieIds();
    %>
<!-- HTML table to display all records in jordanmoviesdata -->
    <h2>Current Records in jordanmoviesdata</h2>
    <table>
        <thead>
            <tr>
                <th>Movie ID (Primary Key)</th>
                <th>Title</th>
                <th>Director</th>
                <th>Release Year</th>
                <th>Rating</th>
            </tr>
        </thead>
        <tbody>
            <%
                for (InceptionRecord movie : movieList) {
            %>
                <tr>
                    <td><%= movie.getMovieId() %></td>
                    <td><%= movie.getTitle() %></td>
                    <td><%= movie.getDirector() %></td>
                    <td><%= movie.getReleaseYear() %></td>
                    <td><%= movie.getRating() %></td>
                </tr>
            <%
                }
            %>
        </tbody>
    </table>
<!-- form for the user to pick a primary key (movie_id) to delete -->
    <h2>Select a Record to Delete</h2>
    <p>Choose a primary key (<strong>Movie ID</strong>) from the dropdown below and submit to permanently delete that record.</p>
<%--Display a message if the table is empty, otherwise render the dropdown form --%>
    <%
        if (movieIds.isEmpty()) {
    %>
        <p><strong>No records are available to delete.</strong></p>
    <%
        } else {
    %>
        <form action="delete_movie.jsp" method="post">
            <label for="movie_id"><strong>Movie ID (Key Field):</strong></label>
            <select name="movie_id" id="movie_id" required>
                <option value="" disabled selected>-- Select a Movie ID --</option>
                <%
                    for (Integer id : movieIds) {
                %>
                    <option value="<%= id %>"><%= id %></option>
                <%
                    }
                %>
            </select>
            <button type="submit">Delete Selected Record</button>
        </form>
    <%
        }
    %>
</body>
</html>