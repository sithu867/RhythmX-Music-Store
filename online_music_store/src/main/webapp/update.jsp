<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<%
    String sidStr = request.getParameter("sid");
    String title = request.getParameter("title");
    String genre = request.getParameter("genre");
    String duration = request.getParameter("duration");
    String song_description = request.getParameter("song_description");
    String artist_id = request.getParameter("artist_id");

    if (sidStr == null || sidStr.trim().isEmpty()) {
%>
    <h2 style="color:red; text-align:center;">Invalid or missing Song ID.</h2>
    <p style="text-align:center;"><a href="display.jsp">Go back</a></p>
<%
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Song - Artist Music Store</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f2f4f8;
            margin: 0;
              padding: 0;
            background-image: url("images/m4.jpg"); 
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
        }
            
        
        h2 {
            text-align: center;
            color: #2c3e50;
        }
        form {
            width: 500px;
            margin: 40px auto;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #34495e;
        }
        input[type="text"], textarea {
            width: 100%;
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        textarea {
            resize: vertical;
        }
        button {
            background-color: #27ae60;
            color: white;
            padding: 10px 18px;
            border: none;
            border-radius: 5px;
            font-size: 15px;
            cursor: pointer;
            margin-right: 10px;
        }
        button:hover {
            background-color: #219150;
        }
        a {
            text-decoration: none;
            color: #888;
            font-size: 14px;
        }
        a:hover {
            text-decoration: underline;
            color: #333;
        }
    </style>
</head>
<body>

<h2>🎵 Update Song Details</h2>

<form action="UpdateServlet" method="post">
    <input type="hidden" name="sid" value="<%= sidStr %>">

    <label>Title:</label>
    <input type="text" name="title" value="<%= (title != null) ? title : "" %>" required>

    <label>Genre:</label>
    <input type="text" name="genre" value="<%= (genre != null) ? genre : "" %>" required>

    <label>Duration:</label>
    <input type="text" name="duration" value="<%= (duration != null) ? duration : "" %>" required>

    <label>Description:</label>
    <textarea name="song_description" required><%= (song_description != null) ? song_description : "" %></textarea>

    <label>Artist ID:</label>
    <input type="text" name="artist_id" value="<%= (artist_id != null) ? artist_id : "" %>" required>

    <button type="submit">Update Song</button>
   <button type="reset">Cancel</button>
</form>

</body>
</html>
