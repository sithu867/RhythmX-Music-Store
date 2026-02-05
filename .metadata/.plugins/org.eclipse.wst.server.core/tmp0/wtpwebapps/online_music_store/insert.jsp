<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("artistId") == null) {
        session.setAttribute("artistId", 1); // Temporary session setup
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Upload New Song</title>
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

        .header {
            background-color: #6c5ce7;
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            letter-spacing: 1px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #ffffff;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.6);
            margin-top: 30px;
        }

        .form-container {
            max-width: 500px;
            margin: 30px auto;
            background-color: rgba(255, 255, 255, 0.95); /* ✅ Slight transparency */
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #34495e;
        }

        input[type="text"],
        input[type="number"],
        textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
            background-color: #fefefe;
        }

        textarea {
            resize: vertical;
        }

        button {
            background-color: #6c5ce7;
            color: white;
            padding: 10px 20px;
            font-size: 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #5a4cc8;
        }
    </style>

    <!-- JavaScript validation -->
    <script>
        function validateForm() {
            const title = document.forms["songForm"]["title"].value.trim();
            const genre = document.forms["songForm"]["genre"].value.trim();
            const duration = document.forms["songForm"]["duration"].value.trim();
            const desc = document.forms["songForm"]["song_description"].value.trim();
            const artistId = document.forms["songForm"]["artist_id"].value.trim();

            if (!title || !genre || !duration || !desc || !artistId) {
                alert("All fields are required.");
                return false;
            }

            const artistNum = parseInt(artistId);
            if (isNaN(artistNum) || artistNum < 1 || artistNum > 10) {
                alert("Artist ID must be a number between 1 and 10.");
                return false;
            }

            return true;
        }
    </script>
</head>
<body>

    <div class="header">
        🎵 Welcome to the Artist Dashboard
    </div>

    <h2>Upload New Song</h2>

    <div class="form-container">
        <form name="songForm" action="InsertServlet" method="post" onsubmit="return validateForm();">

            <label for="title">Title:</label>
            <input type="text" id="title" name="title" required />

            <label for="genre">Genre:</label>
            <input type="text" id="genre" name="genre" required />

            <label for="duration">Duration:</label>
            <input type="text" id="duration" name="duration" required />

            <label for="song_description">Song Description:</label>
            <textarea id="song_description" name="song_description" rows="4" required></textarea>

            <label for="artist_id">Artist ID:</label>
            <input type="text" id="artist_id" name="artist_id" required />

            <button type="submit">Upload Song</button>
            <button type="reset">Cancel</button>
        </form>
    </div>

</body>
</html>
