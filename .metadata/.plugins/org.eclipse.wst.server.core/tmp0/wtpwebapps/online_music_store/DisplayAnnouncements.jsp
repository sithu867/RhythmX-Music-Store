<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Announcement Details</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('images/noti.jpg');
            background-size: 100% 100%;
            padding: 0;
            margin: 0;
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
        
         @media (max-width: 768px) {
            .gallery {
                flex-direction: column;
                align-items: center;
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


        /* MAIN CONTENT */
        .page-content {
            padding: 100px 40px 40px; /* top padding to avoid navbar overlap */
        }

        h2 {
            text-align: center;
            color: white;
            margin-bottom: 30px;
        }

        .announcement-box {
            background-color: lightblue;
            border-left: 6px solid #4CAF50;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            padding: 20px;
            margin-bottom: 25px;
            border-radius: 8px;
            text-align: center;
        }

        .announcement-box h3 {
            margin-top: 0;
            color: #2c3e50;
        }

        .announcement-box p {
            margin: 8px 0;
            line-height: 1.6;
        }
    </style>
</head>
<body>

<!-- Navigation Bar -->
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
<div class="page-content">
    <h2>Announcements</h2>

    <c:forEach var="an" items="${announcement}">
        <div class="announcement-box">
            <h3>${an.title}</h3>
            <p><strong>Content:</strong> ${an.content}</p>
            <p><strong>Category:</strong> ${an.category}</p>
            <p><strong>Target Audience:</strong> ${an.targetAudience}</p>
            <p><strong>Release Date:</strong> ${an.releaseDate}</p>
            <p><strong>Published By:</strong> ${an.publishedBy}</p>
            <p><strong>Publisher Email:</strong> ${an.publisherEmail}</p>
            <p><strong>Publish Date:</strong> ${an.publishDate}</p>
        </div>
        <br>
    </c:forEach>
</div>

</body>
</html>