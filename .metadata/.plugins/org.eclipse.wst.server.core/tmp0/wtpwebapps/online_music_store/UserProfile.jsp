<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Profile - RhythmX</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-image: url('images/upp.jpg');
            background-size: 100% 100%;
            background-position: center;
            background-attachment: fixed;
            background-repeat: no-repeat;
            margin: 0;
            padding-top: 120px; /* Offset for fixed navbar */
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        /* Navbar styles */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #1f3b4d;
            padding: 10px 30px;
            flex-wrap: wrap;
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1000;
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

        .overlay-wrapper {
            background-color: rgba(255, 255, 255, 0.92);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
            max-width: 1000px;
            width: 100%;
        }

        .profile-container {
            display: flex;
            flex-wrap: wrap;
            gap: 30px;
            width: 100%;
        }

        .profile-image {
            flex: 1 1 200px;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .profile-image img {
            width: 180px;
            height: 180px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid #007bff;
            box-shadow: 0 4px 12px rgba(0, 100, 0, 0.3);
        }

        .profile-details {
            flex: 2 1 400px;
        }

        .profile-details h1 {
            color: #007bff;
            margin-bottom: 15px;
            font-size: 28px;
            font-weight: 600;
        }

        .profile-details h2 {
            font-size: 16px;
            margin: 8px 0;
            color: #222;
        }

        .buttons {
            margin-top: 25px;
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
        }

        .buttons a,
        .buttons form {
            display: inline-block;
        }

        .buttons button {
            padding: 10px 22px;
            font-size: 15px;
            border-radius: 8px;
            border: none;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }

        .update-btn {
            background-color: #007bff;
            color: white;
        }

        .update-btn:hover {
            background-color: #0056b3;
            transform: translateY(-2px);
        }

        .delete-btn {
            background-color: #e53935;
            color: white;
        }

        .delete-btn:hover {
            background-color: #b71c1c;
            transform: translateY(-2px);
        }

        @media (max-width: 768px) {
            .profile-container {
                flex-direction: column;
                align-items: center;
            }

            .profile-details {
                text-align: center;
            }

            .buttons {
                justify-content: center;
            }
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
        <a href="ContactUs.jsp">Contact Us</a>
    </div>

    <div class="nav-right">
        <a href="UserProfile.jsp" title="Profile" class="profile-icon">&#128100;</a>
        <a href="Login.jsp">Logout</a>
    </div>
</div>

<!-- Profile Content -->
<div class="overlay-wrapper">
    <div class="profile-container">
        <div class="profile-image">
            <img src="https://cdn-icons-png.flaticon.com/512/2922/2922506.png" alt="User Profile Image">
        </div>

        <div class="profile-details">
            <h1>Hello, ${user.userName}! <br>Welcome to your profile!</h1><br>
            <h2><strong>ID:</strong> ${user.iduser}</h2><br>
            <h2><strong>First Name:</strong> ${user.firstName}</h2><br>
            <h2><strong>Last Name:</strong> ${user.lastName}</h2><br>
            <h2><strong>Email:</strong> ${user.email}</h2><br>
            <h2><strong>Phone Number:</strong> ${user.phoneNumber}</h2><br>
            <h2><strong>Date of Birth:</strong> ${user.birthDate}</h2><br>
            <h2><strong>User Role:</strong> ${user.userRole}</h2><br>
            <h2><strong>Password:</strong> ${user.password}</h2><br><br>

            <div class="buttons">
                <a href="UpdateUserProfile.jsp?iduser=${user.iduser}&firstName=${user.firstName}&lastName=${user.lastName}&userName=${user.userName}&email=${user.email}&phoneNumber=${user.phoneNumber}&birthDate=${user.birthDate}&userRole=${user.userRole}&password=${user.password}">
                    <button class="update-btn">Update</button>
                </a>

                <form action="DeleteProfileServlet" method="post">
                    <input type="hidden" name="iduser" value="${user.iduser}" />
                    <button type="submit" class="delete-btn">Delete</button>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>
