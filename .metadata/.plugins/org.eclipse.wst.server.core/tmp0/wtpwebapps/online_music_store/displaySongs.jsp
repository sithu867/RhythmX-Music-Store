<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>🎵 Explore Songs</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-image: url("https://images.unsplash.com/photo-1511379938547-c1f69419868d");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
        }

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
        }

        .nav-center a {
            color: white;
        }

        .nav-center a:hover {
            background-color: #4f6577;
            border-radius: 4px;
        }

        .nav-right {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .profile-icon {
            text-decoration: none;
            padding: 10px 14px;
            font-size: 18px;
            border-radius: 50%;
            background-color: white;
            color: #1f3b4d;
            transition: background-color 0.3s, color 0.3s;
        }

        .profile-icon:hover {
            background-color: #bbdefb;
            color: #0d47a1;
        }

        .nav-right a:not(.profile-icon) {
            color: white;
        }

        .nav-right a:not(.profile-icon):hover {
            background-color: #4f6577;
            border-radius: 4px;
        }

        .container {
            background-color: rgba(255, 255, 255, 0.95);
            margin: 50px auto;
            padding: 30px;
            border-radius: 12px;
            width: 90%;
            max-width: 1100px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
        }

        h2 {
            text-align: center;
            color: #1a1a1a;
            font-size: 32px;
            margin-bottom: 30px;
        }

        form {
            text-align: right;
            margin-bottom: 20px;
        }

        input[type="text"] {
            padding: 8px;
            width: 240px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        button {
            padding: 8px 15px;
            background-color: #6c5ce7;
            color: white;
            border: none;
            border-radius: 5px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }

        th {
            background-color: #6c5ce7;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .no-songs {
            color: red;
            font-weight: bold;
            text-align: center;
            padding: 20px;
        }

        @media (max-width: 768px) {
            .container {
                padding: 20px;
                margin: 20px;
            }

            h2 {
                font-size: 24px;
            }

            th, td {
                font-size: 14px;
                padding: 8px;
            }

            .nav-center {
                flex-direction: column;
                gap: 10px;
            }

            .nav-right {
                flex-direction: column;
                margin-top: 10px;
            }
        }
    </style>
</head>
<body>

<!-- ✅ Navigation Bar -->
<div class="navbar">
    <div class="brand">🎵 RhythmX</div>

    <div class="nav-center">
        <a href="Home.jsp">Home</a>
        <a href="insertCreatePlaylist.jsp">Playlist</a>
        <a href="DisplayPublicServlet">Songs</a>
        <a href="ReviewsInsert.jsp">Reviews & Ratings</a>
        <a href="DisplayAnnouncementPublicServlet">Notifications</a>
        <a href="ContactUs.jsp">Contact Us</a>
    </div>

    <div class="nav-right">
        <a href="UserProfile.jsp" title="Profile" class="profile-icon">&#128100;</a>
        <a href="Login.jsp">Logout</a>
    </div>
</div>

<!-- Page Content -->
<div class="container">
    <h2>🎵 Explore Songs</h2>

    <!-- Search Bar -->
    <form method="get" action="DisplayPublicServlet">
        <input type="text" name="keyword" placeholder="Search by title..." />
        <button type="submit">Search</button>
    </form>

    <!-- Songs Table -->
    <table>
        <tr>
            <th>SID</th>
            <th>Title</th>
            <th>Genre</th>
            <th>Duration</th>
            <th>Description</th>
            <th>Artist ID</th>
        </tr>

        <c:forEach var="song" items="${allSongs}">
            <tr>
                <td>${song.sid}</td>
                <td>${song.title}</td>
                <td>${song.genre}</td>
                <td>${song.duration}</td>
                <td>${song.song_description}</td>
                <td>${song.artist_id}</td>
            </tr>
        </c:forEach>

        <c:if test="${empty allSongs}">
            <tr>
                <td colspan="6" class="no-songs">No songs found!</td>
            </tr>
        </c:if>
    </table>
</div>

</body>
</html>
