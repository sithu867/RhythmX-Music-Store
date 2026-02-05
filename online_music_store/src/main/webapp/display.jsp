<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Songs</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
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
            color: white;
            text-shadow: 1px 1px 4px black;
            margin-top: 30px;
        }

        table {
            border-collapse: collapse;
            width: 90%;
            margin: 30px auto;
            background-color: rgba(255, 255, 255, 0.88); 
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);   
        }

        th, td {
            border: 1px solid #555;
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #6c5ce7;
            color: white;
        }

        a.button {
            padding: 6px 12px;
            text-decoration: none;
            color: white;
            border-radius: 4px;
            font-size: 14px;
        }

        .edit-btn {
            background-color: #4CAF50;
        }

        .delete-btn {
            background-color: #f44336;
        }

        .no-songs {
            color: red;
            font-weight: bold;
            text-align: center;
            padding: 20px;
        }
    </style>
</head>
<body>

    <h2>🎶 Song List</h2>

    <table>
        <tr>
            <th>SID</th>
            <th>Title</th>
            <th>Genre</th>
            <th>Duration</th>
            <th>Description</th>
            <th>Artist ID</th>
            <th>Actions</th>
        </tr>

        <c:forEach var="song" items="${allSongs}">
            <tr>
                <td>${song.sid}</td>
                <td>${song.title}</td>
                <td>${song.genre}</td>
                <td>${song.duration}</td>
                <td>${song.song_description}</td>
                <td>${song.artist_id}</td>
                <td>
                    <a href="update.jsp?sid=${song.sid}&title=${song.title}&genre=${song.genre}&duration=${song.duration}&song_description=${song.song_description}&artist_id=${song.artist_id}" class="button edit-btn">Edit</a>
                    <a href="DeleteServlet?sid=${song.sid}" 
                       class="button delete-btn"
                       onclick="return confirm('Are you sure you want to delete this song?');">Delete</a>
                </td>
            </tr>
        </c:forEach>

        <c:if test="${empty allSongs}">
            <tr>
                <td colspan="7" class="no-songs">No songs found!</td>
            </tr>
        </c:if>
    </table>

</body>
</html>
