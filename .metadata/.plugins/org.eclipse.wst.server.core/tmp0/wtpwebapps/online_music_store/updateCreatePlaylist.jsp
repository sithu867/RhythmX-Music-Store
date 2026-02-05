<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Playlist</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            padding: 50px;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

        form {
            max-width: 600px;
            margin: auto;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        table {
            width: 100%;
        }

        td {
            padding: 10px 0;
        }

        input[type="text"],
        select,
        textarea {
            width: 100%;
            padding: 10px;
            font-size: 14px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        textarea {
            resize: vertical;
        }

        input[type="radio"] {
            margin-right: 5px;
        }

        label {
            margin-right: 15px;
            font-size: 14px;
        }

        input[type="submit"] {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 15px;
            border-radius: 5px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #2980b9;
        }
    </style>
</head>
<body>

<%
   String id = request.getParameter("id");
   String playlist_name = request.getParameter("playlist_name");
   String select_song = request.getParameter("select_song");
   String select_genre = request.getParameter("select_genre");
   String description = request.getParameter("description");
   String privacy = request.getParameter("privacy");
%>

<h2>Edit Playlist</h2>

<form action="updateCreatePlaylistServlet" method="post">
    <table>
        <tr>
            <td>ID:</td>
            <td><input type="text" name="id" value="<%=id%>" readonly></td>
        </tr>

        <tr>
            <td>Playlist Name:</td>
            <td><input type="text" name="playlist_name" value="<%=playlist_name%>" required></td>
        </tr>

        <tr>
            <td>Select Song:</td>
            <td><input type="text" name="select_song" value="<%=select_song%>" required></td>
        </tr>

        <tr>
            <td>Select Genre:</td>
            <td>
                <select name="select_genre" required>
                    <option value="" disabled <%= (select_genre == null || select_genre.isEmpty()) ? "selected" : "" %>>Select Genre</option>
                    <option value="pop" <%= "pop".equals(select_genre) ? "selected" : "" %>>Pop Music</option>
                    <option value="classic" <%= "classic".equals(select_genre) ? "selected" : "" %>>Classic Music</option>
                    <option value="hiphop" <%= "hiphop".equals(select_genre) ? "selected" : "" %>>Hip-Hop</option>
                    <option value="rhythm" <%= "rhythm".equals(select_genre) ? "selected" : "" %>>Rhythm</option>
                </select>
            </td>
        </tr>

        <tr>
            <td>Description:</td>
            <td>
                <textarea name="description" rows="4" cols="30" required maxlength="250"><%=description%></textarea>
            </td>
        </tr>

        <tr>
            <td>Privacy:</td>
            <td>
                <label>
                    <input type="radio" name="privacy" value="public" <%= "public".equals(privacy) ? "checked" : "" %>> Public
                </label>
                <label>
                    <input type="radio" name="privacy" value="private" <%= "private".equals(privacy) ? "checked" : "" %>> Private
                </label>
            </td>
        </tr>

        <tr>
            <td colspan="2" style="text-align: center;">
                <input type="submit" value="Submit">
            </td>
        </tr>
    </table>
</form>
</body>
</html>
