<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Playlist - RhythmX</title>
    <style>
        /* Navigation Bar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #1f3b4d;
            padding: 10px 30px;
            flex-wrap: wrap;
        }

        .navbar .brand {
            color: white;
            font-size: 20px;
            font-weight: bold;
        }

        .nav-center {
            flex-grow: 1;
            display: flex;
            justify-content: center;
            gap: 25px;
        }

        .nav-center a,
        .nav-right a {
            text-decoration: none;
            padding: 12px;
            font-size: 16px;
            color: white;
        }

        .nav-center a:hover,
        .nav-right a:hover {
            background-color: #4f6577;
            border-radius: 4px;
        }

        .profile-icon {
            background-color: white;
            color: #1f3b4d;
            padding: 10px;
            border-radius: 50%;
            font-size: 18px;
        }

        @media (max-width: 768px) {
            .nav-center {
                flex-direction: column;
                gap: 10px;
            }

            .nav-right {
                flex-direction: column;
                margin-top: 10px;
            }
        }

        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background-image: url('images/m5.jpg');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            min-height: 100vh;
        }

        .container {
            max-width: 650px;
            margin: 60px auto;
            background-color: #ffffff;
            padding: 35px 40px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
        }

        form .form-group {
            display: flex;
            flex-direction: column;
            margin-bottom: 20px;
        }

        label {
            margin-bottom: 6px;
            font-weight: 500;
            color: #333;
        }

        input[type="text"],
        select,
        textarea {
            padding: 10px;
            font-size: 14px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        textarea {
            resize: vertical;
        }

        .radio-group {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        input[type="radio"] {
            margin-right: 5px;
        }

        .submit-btn {
            text-align: center;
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

<!-- Navigation Bar -->
<div class="navbar">
    <div class="brand">🎵 RhythmX</div>
    <div class="nav-center">
        <a href="#">Home</a>
        <a href="insertCreatePlaylist.jsp">Playlist</a>
        <a href="DisplayPublicServlet">Songs</a>
        <a href="ReviewsInsert.jsp">Reviews & Ratings</a>
        <a href="DisplayAnnouncementPublicServlet">Notifications</a>
        <a href="ContactUs.jsp">Contact Us</a>
    </div>
    <div class="nav-right">
        <a href="UserProfile.jsp" class="profile-icon" title="Profile">&#128100;</a>
        <a href="Login.jsp">Logout</a>
    </div>
</div>

<!-- Playlist Form -->
<div class="container">
    <h2>Create a Playlist</h2>
    <form action="InsertCreatePlylistServlet" method="post">
        
        <div class="form-group">
            <label for="playlist_name">Playlist Name:</label>
            <input type="text" name="playlist_name" id="playlist_name" required 
                   pattern="^[A-Za-z0-9 ]{3,30}$"
                   title="3-30 characters, no special characters">
        </div>

        <div class="form-group">
            <label for="select_song">Song Name:</label>
            <input type="text" name="select_song" id="select_song" required>
        </div>

        <div class="form-group">
            <label for="select_genre">Select Genre:</label>
            <select name="select_genre" id="select_genre" required>
                <option value="" disabled selected>Select Genre</option>
                <option value="pop">Pop Music</option>
                <option value="classic">Classic Music</option>
                <option value="hiphop">Hip-Hop</option>
                <option value="rhythm">Rhythm</option>
            </select>
        </div>

        <div class="form-group">
            <label for="description">Description:</label>
            <textarea name="description" id="description" rows="4" maxlength="1000" required placeholder="Max 1000characters"></textarea>
        </div>

        <div class="form-group">
            <label>Privacy:</label>
            <div class="radio-group">
                <label><input type="radio" name="privacy" value="public" required> Public</label>
                <label><input type="radio" name="privacy" value="private" required> Private</label>
            </div>
        </div>

        <div class="submit-btn">
            <input type="submit" value="Submit">
        </div>

    </form>
</div>

</body>
</html>