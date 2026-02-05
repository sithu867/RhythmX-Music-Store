<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Announcement - RhythmX Admin</title>

<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-image: url('images/ann.jpg');
        background-size: cover;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
    }

    form {
        background-color: #ffffff;
        padding: 35px 45px;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        width: 480px;
        max-width: 90%;
    }

    h2 {
        text-align: center;
        color: #3c1239;
        margin-bottom: 25px;
    }

    label {
        display: block;
        margin-top: 15px;
        font-weight: 600;
        color: #333;
    }

    input[type="text"],
    input[type="email"],
    input[type="date"],
    textarea,
    select {
        width: 100%;
        padding: 10px 12px;
        margin-top: 6px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
        box-sizing: border-box;
        transition: border 0.3s ease;
    }

    input[type="text"]:focus,
    input[type="email"]:focus,
    input[type="date"]:focus,
    textarea:focus,
    select:focus {
        border-color: #3c1239;
        outline: none;
    }

    textarea {
        resize: vertical;
        height: 100px;
    }

    input[type="radio"] {
        margin-right: 8px;
        margin-left: 10px;
        transform: scale(1.1);
    }

    .radio-group {
        margin-top: 8px;
    }

    button {
        margin-top: 25px;
        width: 100%;
        padding: 12px;
        background-color: #3c1239;
        color: #fff;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    button:hover {
        background-color: #521953;
    }

    /* Responsive */
    @media (max-width: 500px) {
        form {
            padding: 25px;
        }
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

<%
    String id = request.getParameter("anid");
    String title = request.getParameter("title");
    String content = request.getParameter("content");
    String category = request.getParameter("category");
    String targetAudience = request.getParameter("targetAudience");
    String releaseDate = request.getParameter("releaseDate");
    String publishedBy = request.getParameter("publishedBy");
    String publisherEmail = request.getParameter("publisherEmail");
    String publishDate = request.getParameter("publishDate");
%>

<form action="UpdateAnnouncement" method="post">
    <h2>Update Announcement</h2>

    <label>Announcement ID</label>
    <input type="text" name="anid" value="<%=id%>" readonly>

    <label>Title</label>
    <input type="text" name="title" value="<%=title%>" required minlength="5" maxlength="100">

    <label>Content</label>
    <textarea name="content" required minlength="10" maxlength="500"><%=content%></textarea>

    <label>Category</label>
    <select name="category">
        <option <%= "Release".equals(category) ? "selected" : "" %>>Release</option>
        <option <%= "Maintenance".equals(category) ? "selected" : "" %>>Maintenance</option>
        <option <%= "Feature".equals(category) ? "selected" : "" %>>Feature</option>
        <option <%= "Promotion".equals(category) ? "selected" : "" %>>Promotion</option>
    </select>

    <label>Target Audience:</label>
    <div class="radio-group">
        <input type="radio" name="target_audience" value="All" <%= "All".equals(targetAudience) ? "checked" : "" %>> All
        <input type="radio" name="target_audience" value="Artists" <%= "Artists".equals(targetAudience) ? "checked" : "" %>> Artists
        <input type="radio" name="target_audience" value="Customers" <%= "Customers".equals(targetAudience) ? "checked" : "" %>> Customers
    </div>

    <label>Release Date:</label>
    <input type="date" name="release_date" value="<%=releaseDate%>" required>

    <label>Published By:</label>
    <input type="text" name="published_by" value="<%=publishedBy%>" required pattern="^[A-Za-z ]{3,50}$" title="3–50 letters and spaces only">

    <label>Publisher Gmail:</label>
    <input type="email" name="publisher_email" value="<%=publisherEmail%>" required
           pattern="[a-zA-Z0-9._%+-]+@gmail\.com"
           title="Enter a valid Gmail address (example@gmail.com)">

    <label>Publish Date:</label>
    <input type="date" name="publish_date" value="<%=publishDate%>" required>

    <button type="submit">Update Announcement</button>
</form>

</body>
</html>