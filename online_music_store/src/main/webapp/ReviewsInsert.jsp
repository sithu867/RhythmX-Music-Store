<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Music Review Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-image: url('https://images.unsplash.com/photo-1511379938547-c1f69419868d');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            min-height: 100vh;
            margin: 0;
        }

        /* ✅ NAVBAR STYLES */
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

        /* ✅ FORM STYLES */
        .form-container {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 10px;
            max-width: 700px;
            margin: 60px auto;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.3);
        }

        h2 {
            font-weight: bold;
            color: #ffffff;
            text-align: center;
            margin-bottom: 30px;
            text-transform: uppercase;
            background-color: rgba(0, 0, 0, 0.6);
            padding: 12px;
            border-radius: 8px;
        }

        .form-control {
            border-radius: 5px;
        }

        .text-end {
            text-align: right;
        }
    </style>

    <!-- ✅ Validation Script -->
    <script>
    function validateForm() {
        const name = document.forms["reviewForm"]["name"].value.trim();
        const reviewtitle = document.forms["reviewForm"]["reviewtitle"].value.trim();
        const rating = document.forms["reviewForm"]["rating"].value.trim();

        if (!name) {
            alert("Name is required.");
            return false;
        }
        if (!/^[A-Z]/.test(name)) {
            alert("First letter of Name must be capital.");
            return false;
        }

        if (!reviewtitle) {
            alert("Review title is required.");
            return false;
        }
        if (!/^[A-Z]/.test(reviewtitle)) {
            alert("First letter of Review Title must be capital.");
            return false;
        }

        const ratingNum = parseInt(rating);
        if (isNaN(ratingNum) || ratingNum < 1 || ratingNum > 5) {
            alert("Rating must be a number between 1 and 5.");
            return false;
        }

        return true;
    }
    </script>
</head>
<body>

<!-- ✅ NAVIGATION BAR -->
<div class="navbar">
    <div class="brand">🎵 RhythmX</div>

    <div class="nav-center">
        <a href="Home.jsp">Home</a>
        <a href="insertCreatePlaylist.jsp">Playlist</a>
        <a href="DisplayPublicServlet">Songs</a>
        <a href="#">Reviews & Ratings</a>
        <a href="DisplayAnnouncementPublicServlet">Notifications</a>
        <a href="ContactUs.jsp">Contact Us</a>
    </div>

    <div class="nav-right">
        <a href="UserProfile.jsp" title="Profile" class="profile-icon">&#128100;</a>
        <a href="Login.jsp">Logout</a>
    </div>
</div>

<!-- ✅ REVIEW FORM -->
<div class="container">
    <div class="form-container">
        <h2>Customer Review Form</h2>
        <form name="reviewForm" action="ReviewsInsertServlet" method="post" onsubmit="return validateForm();">

            <div class="mb-3">
                <label for="name" class="form-label">Name</label>
                <input type="text" class="form-control" id="name" name="name" required>
            </div>

            <div class="mb-3">
                <label for="musicitem" class="form-label">Music Item</label>
                <input type="text" class="form-control" id="musicitem" name="musicitem" required>
            </div>

            <div class="mb-3">
                <label for="reviewtitle" class="form-label">Review Title</label>
                <input type="text" class="form-control" id="reviewtitle" name="reviewtitle" required>
            </div>

            <div class="mb-3">
                <label for="review" class="form-label">Review</label>
                <textarea class="form-control" id="review" name="review" rows="3" required></textarea>
            </div>

            <div class="mb-3">
                <label for="rating" class="form-label">Rating (1 to 5)</label>
                <input type="number" class="form-control" id="rating" name="rating" min="1" max="5" required>
            </div>

            <div class="text-end">
                <button type="submit" class="btn btn-success">Submit</button>
            </div>

        </form>
    </div>
</div>

</body>
</html>
