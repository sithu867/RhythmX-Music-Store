<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>🎵 RhythmX - All Reviews</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #0b2545; /* Dark Blue Background */
        margin: 0;
        padding: 40px 20px;
        color: #ffffff;
    }

    h2 {
        text-align: center;
        font-size: 32px;
        margin-bottom: 30px;
        color: #ffffff;
        text-shadow: 1px 1px 2px #000;
    }

    .search-bar {
        margin-bottom: 30px;
        text-align: left;
        padding-left: 50px;
    }

    .search-bar input[type="text"] {
        padding: 10px;
        width: 280px;
        font-size: 15px;
        border-radius: 6px;
        border: 1px solid #ccc;
        outline: none;
    }

    .search-bar button {
        padding: 10px 16px;
        font-size: 14px;
        border: none;
        border-radius: 6px;
        background-color: #1e88e5; /* Bright blue */
        color: white;
        cursor: pointer;
        margin-left: 8px;
        transition: 0.3s;
    }

    .search-bar button:hover {
        background-color: #1565c0;
    }

    table {
        width: 95%;
        margin: auto;
        border-collapse: collapse;
        background-color: #102c57; /* Very dark blue-gray for table */
        box-shadow: 0 8px 16px rgba(0,0,0,0.3);
        border-radius: 12px;
        overflow: hidden;
        color: #ffffff;
    }

    th {
        background-color: #1c3b6f; /* Slightly lighter dark blue */
        color: #ffffff;
        padding: 14px;
        font-size: 16px;
        text-align: center;
    }

    td {
        text-align: center;
        padding: 12px;
        font-size: 14px;
        border-bottom: 1px solid #2c3e50;
    }

    tr.even-row {
        background-color: #1a2c4a; /* deep navy */
    }

    tr.odd-row {
        background-color: #23395d;
    }

    tr:hover {
        background-color: #2a4d77;
        transition: 0.3s;
    }

    a button {
        background-color: #f39c12;
        color: white;
        border: none;
        padding: 8px 14px;
        border-radius: 5px;
        font-weight: bold;
        cursor: pointer;
        margin-right: 5px;
    }

    a button:hover {
        background-color: #d78c0d;
    }

    form button.delete-btn {
        background-color: #e74c3c;
        color: white;
        padding: 8px 14px;
        border: none;
        border-radius: 5px;
        font-weight: bold;
        cursor: pointer;
    }

    form button.delete-btn:hover {
        background-color: #c0392b;
    }
</style>
</head>
<body>

<h2>🎧 All Reviews</h2>

<div class="search-bar">
    <input type="text" id="searchInput" placeholder="Search by Music Item..." />
    <button onclick="filterReviews()">Search</button>
</div>

<table id="reviewsTable">
<tr>
   <th>Review ID</th>
   <th>Name</th>
   <th>Music Item</th>
   <th>Review Title</th>
   <th>Review</th>
   <th>Rating</th>
   <th>Action</th>
</tr>

<c:forEach var="review_details" items="${allReviews}" varStatus="loop">
   <tr class="${loop.index % 2 == 0 ? 'even-row' : 'odd-row'}">
      <td>${review_details.reviewid}</td>
      <td>${review_details.name}</td>
      <td>${review_details.musicitem}</td>
      <td>${review_details.reviewtitle}</td>
      <td>${review_details.review}</td>
      <td>${review_details.rating}</td>
      <td>
         <a href="ReviewUpdate.jsp?reviewid=${review_details.reviewid}&name=${review_details.name}&musicitem=${review_details.musicitem}&reviewtitle=${review_details.reviewtitle}&review=${review_details.review}&rating=${review_details.rating}">
            <button>Update</button>
         </a>
         <form action="ReviewDeleteServlet" method="post" style="display:inline;">
            <input type="hidden" name="reviewid" value="${review_details.reviewid}" />
            <button type="submit" class="delete-btn">Delete</button>
         </form>
      </td>
   </tr>
</c:forEach>
</table>

<script>
function filterReviews() {
    var input = document.getElementById("searchInput").value.toLowerCase();
    var table = document.getElementById("reviewsTable");
    var rows = table.getElementsByTagName("tr");

    for (var i = 1; i < rows.length; i++) {
        var musicItemCell = rows[i].getElementsByTagName("td")[2];
        if (musicItemCell) {
            var text = musicItemCell.textContent || musicItemCell.innerText;
            rows[i].style.display = text.toLowerCase().includes(input) ? "" : "none";
        }
    }
}
</script>

</body>
</html>