<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>RhythmX - Online Music Store</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #f8f9fa, #e0f7fa);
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

        .hero {
            text-align: center;
            padding: 100px 20px 40px;
            color: #333;
        }

        .hero h1 {
            font-size: 48px;
            margin-bottom: 10px;
        }

        .hero p {
            font-size: 18px;
            color: #555;
        }

        .gallery {
            display: flex;
            justify-content: center;
            gap: 20px;
            padding: 40px 0;
        }

        .gallery img {
            width: 300px;
            height: 200px;
            object-fit: cover;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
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

        /* Footer */
        .footer {
            background-color: #1f3b4d;
            color: white;
            text-align: center;
            padding: 20px 10px;
            margin-top: 40px;
            font-size: 14px;
        }

        .footer a {
            color: #bbdefb;
            text-decoration: none;
            margin: 0 10px;
        }

        .footer a:hover {
            text-decoration: underline;
        }

        .social-icons {
            margin-top: 10px;
        }

        .social-icons a img {
            width: 30px;
            height: 30px;
            margin: 0 8px;
            vertical-align: middle;
            transition: transform 0.3s;
        }

        .social-icons a img:hover {
            transform: scale(1.1);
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
            <a href="UserProfile.jsp" title="Profile" class="profile-icon">&#128100;</a>
            <a href="Login.jsp">Logout</a>
        </div>
    </div>

    <!-- Hero Section -->
    <div class="hero">
        <h1>🎵 Welcome to RhythmX! 🎵</h1>
        <p>Your world of music – discover, stream, and enjoy!</p>
    </div>

    <!-- Image Gallery -->
    <div class="gallery">
        <img src="images/m1.jpg" alt="Music 1">
        <img src="images/m2.jpg" alt="Music 2">
        <img src="images/m3.jpg" alt="Music 3">
    </div>

    <!-- Footer Section -->
    <div class="footer">
        &copy; 2025 RhythmX Music Store. All rights reserved.
        <br><br>
        <a href="terms.jsp">Terms & Conditions</a>
        <div class="social-icons">
            <a href="https://facebook.com" target="_blank" title="Facebook">
                <img src="https://cdn-icons-png.flaticon.com/512/733/733547.png" alt="Facebook">
            </a>
            <a href="https://instagram.com" target="_blank" title="Instagram">
                <img src="https://cdn-icons-png.flaticon.com/512/2111/2111463.png" alt="Instagram">
            </a>
            <a href="https://twitter.com" target="_blank" title="Twitter">
                <img src="https://cdn-icons-png.flaticon.com/512/733/733579.png" alt="Twitter">
            </a>
        </div>
    </div>

</body>
</html>
