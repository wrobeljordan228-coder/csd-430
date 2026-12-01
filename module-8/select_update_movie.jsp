<%--
============================================================================
Jordan Wrobel
11/30/2026
CSD-430 Module 8
Displaying an HTML dropdown populated with movie_id keys from
jordanmoviesdata so the user can select a record to update.
"it worked up until submitting the edited changes. then it gave me a http 404 error page."
prompt. Gemini, Google, 30 November 2026,
https://gemini.google.com/app.
============================================================================
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<jsp:useBean id="movieBean" class="com.csd430.model.InceptionRecord" scope="page" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CSD 430 - Select Movie to Update</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <main>
        <h1>Update a Movie Record</h1>
        <p>Select a Movie ID from the dropdown below to load its details for editing.</p>
        
<!-- HTML starting the record selection form on select_update_movie.jsp and
setting up the dropdown menu that holds the database keys -->

        <form action="update_form.jsp" method="GET">
            <label for="movieId">Choose Movie ID:</label>
            <select id="movieId" name="movieId" required>
                <option value="">-- Select Movie ID --</option>
                <%
                    List<Integer> movieIds = movieBean.getMovieIds();
                    for (Integer id : movieIds) {
                %>
                    <option value="<%= id %>"><%= id %></option>
                <%
                    }
                %>
            </select>

            <button type="submit">Load Movie for Update</button>
        </form>

        <p><a href="index.jsp">Back to Home</a></p>
    </main>
</body>
</html>