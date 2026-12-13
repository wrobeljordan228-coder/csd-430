<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.csd430.model.InceptionRecord" %>
<%--
    Jordan Wrobel
    12/11/2026
    CSD-430 Module 9 (Project Part 4)
    Return JSP page that deletes the selected movie_id record, displays all remaining
    records in the same 5-field table (preserving thead when empty), and providing a
    dropdown of remaining primary keys for further deletions.
    "alright well this is what it looks like when i click run on server on the module9_form.jsp 
    file. you can see the movie ids or primary keys are not 1, 2, 3...
    they start at 13, 14, 15... is that okay do you think? or should i fix it somehow?" prompt.
    Gemini, Google, 12 December 2027, https://gemini.google.com/app.
--%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CSD 430 Project Part 4 - Remaining Movie Records</title>
<!-- CSS styling -->
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; line-height: 1.5; }
        table { border-collapse: collapse; width: 100%; margin: 16px 0 24px 0; }
        th, td { border: 1px solid black; padding: 10px 12px; text-align: left; }
        th { background-color: lightgray; }
        .desc-box { background-color: whitesmoke; border-left: 4px solid black; padding: 12px 16px; margin-bottom: 20px; }
        .status-msg { padding: 10px 14px; background-color: aliceblue; border: 1px solid steelblue; margin-bottom: 16px; }
    </style>
</head>
<body>
    <h1>CSD 430 Project Part 4: Updated Movie Database Records</h1>
<!-- table overview and field decriptions -->
    <div class="desc-box">
        <h2>Overall Data Description</h2>
        <p>
            Updated view of the <strong>jordanmoviesdata</strong> table in the <strong>CSD430</strong> MySQL database
            after processing your deletion request. All remaining movie records and primary keys are listed below.
        </p>
        <h3>Field and Record Descriptions</h3>
        <ul>
            <li><strong>Movie ID (movie_id):</strong> Auto-incremented integer primary key identifying each movie record.</li>
            <li><strong>Title (title):</strong> Official title of the film.</li>
            <li><strong>Director (director):</strong> Director credited for the film.</li>
            <li><strong>Release Year (release_year):</strong> Four-digit theatrical release year.</li>
            <li><strong>Rating (rating):</strong> Audience and critic score on a 10-point decimal scale.</li>
        </ul>
    </div>
<%--
process the movie_id parameter,
Instantiate InceptionRecord JavaBean.
Parse the movie_id and execute deleteMovie() in MySQL.
Re-query all remaining records and primary keys to refresh the view.
 --%>
    <%
        InceptionRecord movieBean = new InceptionRecord();
        String selectedIdParam = request.getParameter("movie_id");
        boolean wasDeleted = false;
        int deletedId = -1;

        if (selectedIdParam != null && !selectedIdParam.trim().isEmpty()) {
            deletedId = Integer.parseInt(selectedIdParam.trim());
            wasDeleted = movieBean.deleteMovie(deletedId);
        }

        List<InceptionRecord> remainingMovies = movieBean.getAllMovies();
        List<Integer> remainingIds = movieBean.getMovieIds();
    %>
<%--Display confirmation message if the selected record was removed --%>
    <%
        if (wasDeleted) {
    %>
        <p class="status-msg">Record with <strong>Movie ID <%= deletedId %></strong> was successfully deleted.</p>
    <%
        }
    %>
<!-- HTML table to show all remaining records, thead remains visible even when tbody has no rows left -->
    <h2>Remaining Records in jordanmoviesdata</h2>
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
<%--Iterate over remaining records and output each row outside of scriplet print statements --%>
            <%
                for (InceptionRecord movie : remainingMovies) {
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
<!-- Form for the user to keep deleting records -->
    <h2>Delete Another Record</h2>
    <p>Select another remaining primary key (<strong>Movie ID</strong>) below to delete another record, or return to the initial page.</p>
<%--Notifying the user when all the records are gone. --%>
    <%
        if (remainingIds.isEmpty()) {
    %>
        <p><strong>All records have been deleted.</strong></p>
    <%
        } else {
    %>
        <form action="delete_movie.jsp" method="post">
            <label for="movie_id"><strong>Remaining Movie IDs (Key Field):</strong></label>
            <select name="movie_id" id="movie_id" required>
                <option value="" disabled selected>-- Select a Movie ID --</option>
                <%
                    for (Integer id : remainingIds) {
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
<!-- Navigation link to go back to the Module 9 view -->
    <p><a href="module9_form.jsp">Back to Initial Record Table</a></p>
</body>
</html>