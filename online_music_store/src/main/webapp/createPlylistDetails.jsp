<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Playlist Table</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            padding: 40px;
        }
          body {
           
            font-family: Arial, sans-serif;
            background-image: url('images/playlist.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
           
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

        #searchInput {
            width: 300px;
            padding: 10px;
            margin-bottom: 20px;
            border-radius: 5px;
            border: 1px solid #ccc;
            display: block;
            margin-left: auto;
            margin-right: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            overflow: hidden;
        }

        th, td {
            padding: 12px 15px;
            text-align: center;
        }

        th {
            background-color: #2c3e50;
            color: #ffffff;
            font-weight: bold;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #e1f5fe;
        }

        button {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 8px 14px;
            margin: 4px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }

        button:hover {
            background-color: #2980b9;
        }

        form {
            display: inline;
        }

        a {
            text-decoration: none;
        }
    </style>
</head>
<body>
    <h2>Create Playlist Table</h2>
    
    <input type="text" id="searchInput" placeholder="Search...">

    <table>
        <tr>
            <th>ID</th>
            <th>Playlist Name</th>
            <th>Selected Song</th>
            <th>Genre</th>
            <th>Description</th>
            <th>Privacy</th>
            <th>Actions</th>
        </tr>

        <c:forEach var="createplaylist" items="${allcreatePlaylists}">
            <tr>
                <td>${createplaylist.id}</td>
                <td>${createplaylist.playlist_name}</td>
                <td>${createplaylist.select_song}</td>
                <td>${createplaylist.select_genre}</td>
                <td>${createplaylist.description}</td>
                <td>${createplaylist.privacy}</td>
                <td>
                    <a href="updateCreatePlaylist.jsp?id=${createplaylist.id}&playlist_name=${createplaylist.playlist_name}&select_song=${createplaylist.select_song}&select_genre=${createplaylist.select_genre}&description=${createplaylist.description}&privacy=${createplaylist.privacy}">
                        <button>Update</button>
                    </a>

                    <form action="deleteCreatePlaylistServlet" method="post">
                        <input type="hidden" name="id" value="${createplaylist.id}">
                        <button type="submit">Delete</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
    </table>
    
    <script>
    function filterTable() {
        var input, filter, table, tr, td, i, j, txtValue;
        input = document.getElementById("searchInput");
        filter = input.value.toUpperCase();
        table = document.querySelector("table");
        tr = table.getElementsByTagName("tr");

        for (i = 1; i < tr.length; i++) { // start from 1 to skip header
            tr[i].style.display = "none"; // hide row by default
            td = tr[i].getElementsByTagName("td");
            for (j = 0; j < td.length; j++) {
                if (td[j]) {
                    txtValue = td[j].textContent || td[j].innerText;
                    if (txtValue.toUpperCase().indexOf(filter) > -1) {
                        tr[i].style.display = "";
                        break;
                    }
                }
            }
        }
    }

    document.getElementById("searchInput").addEventListener("input", filterTable);
    </script>
</body>
</html>
