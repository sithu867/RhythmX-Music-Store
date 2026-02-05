<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Us - RhythmX</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-image: url('https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            color: #fff;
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

        .overlay {
            background-color: rgba(0, 0, 0, 0.6);
            min-height: 100vh;
            padding: 60px 20px 30px;
        }

        .container {
            max-width: 700px;
            margin: auto;
            background-color: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.25);
        }

        h2 {
            text-align: center;
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 30px;
            color: #2c3e50;
        }

        p {
            font-size: 16px;
            line-height: 1.8;
            color: #333;
        }

        .contact-info {
            margin-top: 20px;
        }

        .contact-info p {
            margin: 10px 0;
        }

        .contact-info strong {
            display: inline-block;
            width: 120px;
            color: #000;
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
        <a href="#">Contact Us</a>
    </div>
    <div class="nav-right">
        <a href="UserProfile.jsp" title="Profile" class="profile-icon">&#128100;</a>
        <a href="Login.jsp">Logout</a>
    </div>
</div>

<!-- ✅ Contact Content -->
<div class="overlay">
    <div class="container">
        <h2>📞 Contact Us</h2>
        <p>We would love to hear from you! Reach out to us using the contact details below.</p>

        <div class="contact-info">
            <p><strong>Email:</strong> support@rhythmx.com</p>
            <p><strong>Phone:</strong> ‪+94 77 123 4567‬</p>
            <p><strong>Address:</strong> No. 12, Melody Lane, Colombo, Sri Lanka</p>
            <p><strong>Working Hours:</strong> Mon–Fri, 9:00 AM – 5:00 PM</p>
        </div>
    </div>
</div>

</body>
</html>
