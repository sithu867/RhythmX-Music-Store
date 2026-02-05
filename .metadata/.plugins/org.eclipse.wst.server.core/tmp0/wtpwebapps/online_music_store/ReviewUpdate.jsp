<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Review</title>
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<style>
    body {
        background: linear-gradient(135deg, #fdfcfb, #e2d1c3);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 30px;
    }

    .form-container {
        background-color: #ffffff;
        border-radius: 10px;
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
        padding: 30px;
        max-width: 600px;
        width: 100%;
    }

    .form-label {
        font-weight: 500;
        color: #333;
    }

    .btn-success {
        width: 100%;
        font-weight: bold;
    }

    h2 {
        text-align: center;
        color: #444;
        margin-bottom: 25px;
    }
</style>
</head>
<body>
<%
   String reviewid = request.getParameter("reviewid");
   String name = request.getParameter("name");
   String musicitem = request.getParameter("musicitem");
   String reviewtitle = request.getParameter("reviewtitle");
   String review = request.getParameter("review");
   String rating = request.getParameter("rating");
%>

<div class="form-container">
    <h2>Update Review</h2>
    <form action="ReviewUpdateServlet" method="post">
        <div class="mb-3">
            <label for="reviewid" class="form-label">Review ID</label>
            <input type="text" class="form-control" id="reviewid" name="reviewid" value="<%= reviewid %>" readonly>
        </div>

        <div class="mb-3">
            <label for="name" class="form-label">Name</label>
            <input type="text" class="form-control" id="name" name="name" value="<%= name %>" required>
        </div>

        <div class="mb-3">
            <label for="musicitem" class="form-label">Music Item</label>
            <input type="text" class="form-control" id="musicitem" name="musicitem" value="<%= musicitem %>" required>
        </div>

        <div class="mb-3">
            <label for="reviewtitle" class="form-label">Review Title</label>
            <input type="text" class="form-control" id="reviewtitle" name="reviewtitle" value="<%= reviewtitle %>" required>
        </div>

        <div class="mb-3">
            <label for="review" class="form-label">Review</label>
            <textarea class="form-control" id="review" name="review" rows="3" required><%= review %></textarea>
        </div>

        <div class="mb-3">
            <label for="rating" class="form-label">Rating (1 to 5)</label>
            <input type="number" class="form-control" id="rating" name="rating" value="<%= rating %>" min="1" max="5" required>
        </div>

        <button type="submit" class="btn btn-success">Submit</button>
    </form>
</div>

</body>
</html>
