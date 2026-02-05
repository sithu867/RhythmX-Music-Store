<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body><%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Post Announcement - RhythmX Admin</title>

<!-- Embedded CSS -->
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-image: url('images/ann.jpg');
        background-size: cover;
        background-position: center;
        background-attachment: fixed;
        color: black;
        margin: 0;
    }

    .navbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        background-color: #1f3b4d;
        padding: 15px 30px;
        color: white;
    }

    .navbar .logo {
        font-size: 22px;
        font-weight: bold;
    }

    .navbar .nav-links {
        display: flex;
        gap: 25px;
    }

    .navbar .nav-links a {
        color: white;
        text-decoration: none;
        font-weight: bold;
    }

    .navbar .nav-links a:hover {
        text-decoration: underline;
    }

    .form-wrapper {
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: calc(100vh - 80px);
        padding: 30px;
    }

    form {
        background-color: #e6f2ff;
        backdrop-filter: blur(8px);
        padding: 30px;
        border-radius: 12px;
        width: 400px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    }

    form label {
        font-weight: bold;
        display: block;
        margin-top: 10px;
        color: darkblue;
    }

    form input[type="text"],
    form input[type="email"],
    form input[type="date"],
    form textarea,
    form select {
        width: 100%;
        padding: 8px;
        margin-top: 4px;
        border: none;
        border-radius: 6px;
        font-size: 14px;
    }

    form textarea {
        resize: vertical;
        height: 80px;
    }

    input[type="radio"] {
        margin-right: 5px;
    }

    button {
        margin-top: 15px;
        padding: 10px 20px;
        background-color: black;
        border: none;
        border-radius: 6px;
        color: #fff;
        font-weight: bold;
        cursor: pointer;
        width: 100%;
        transition: background-color 0.3s ease;
    }

    button:hover {
        background-color: #87ceeb;
        color: black;
    }
    
    h2{
    text-align:center;
    }
</style>

<script>
    window.addEventListener('DOMContentLoaded', () => {
        const today = new Date().toISOString().split('T')[0];
        document.querySelector('input[name="publish_date"]').setAttribute('min', today);
    });
</script>

</head>
<body>

<div class="navbar">
    <div class="logo">RhythmX Admin</div>
    <div class="nav-links">
    	<a href="AdminDashboardServlet">Manage Users</a>
        <a href="#">Create Announcements</a>
        <a href="AnnouncementGetAll">Announcements</a>
    </div>
</div>

<div class="form-wrapper">
    <form action="InsertAnnouncementServlet" method="post">
    
          <h2>Announcement Creation</h2>
    
        <label>Title</label>
        <input type="text" name="title" placeholder="Announcement Title" required minlength="5" maxlength="100">
        
        <label>Content</label>
        <textarea name="content" placeholder="Enter announcement content..." required minlength="10" maxlength="500"></textarea>
        
        <label>Category</label>
        <select name="category" required>
            <option>Release</option>
            <option>Maintenance</option>
            <option>Feature</option>
            <option>Promotion</option>
        </select>
        
        <label>Target Audience:</label>
        <input type="radio" name="target_audience" value="All" checked> All
        <input type="radio" name="target_audience" value="Artists"> Artists
        <input type="radio" name="target_audience" value="Customers"> Customers
        
        <label>Release Date:</label>
        <input type="date" name="release_date" required>
        
        <label>Published By:</label>
        <input type="text" name="published_by" placeholder="Publisher's Name" required>
        
        <label>Publisher Gmail:</label>
        <input type="email" name="publisher_email" placeholder="example@gmail.com" pattern="[a-zA-Z0-9._%+-]+@gmail\.com" title="Enter a valid Gmail address (example@gmail.com)" required>
        
        <label>Publish Date:</label>
        <input type="date" name="publish_date" required>
        
        <button type="submit">Post Announcement</button>
    </form>
</div>

</body>
</html>

</body>
</html>