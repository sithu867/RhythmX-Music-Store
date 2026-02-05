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
        background: #f1f8ff;
        padding: 40px;
    }

    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 30px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background-color: #fff;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    th, td {
        padding: 12px 15px;
        text-align: center;
        border: 1px solid #ddd;
    }

    th {
        background-color: #add8e6;
        color: #000;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    tr:hover {
        background-color: #e0f7ff;
    }

    .action-btn {
        padding: 6px 12px;
        margin: 2px;
        text-decoration: none;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }

    .update-btn {
        background-color: #4CAF50;
        color: white;
    }

    .delete-btn {
        background-color: #f44336;
        color: white;
    }
</style>
</head>
<body>

<h2>All Announcements</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Content</th>
        <th>Category</th>
        <th>Target Audience</th>
        <th>Release Date</th>
        <th>Published By</th>
        <th>Publisher Email</th>
        <th>Publish Date</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="an" items="${allAnnouncements}">
        <tr>
            <td>${an.id}</td>
            <td>${an.title}</td>
            <td>${an.content}</td>
            <td>${an.category}</td>
            <td>${an.targetAudience}</td>
            <td>${an.releaseDate}</td>
            <td>${an.publishedBy}</td>
            <td>${an.publisherEmail}</td>
            <td>${an.publishDate}</td>
            <td>
                <a href ="UpdateAnnouncement.jsp?anid=${an.id}&title=${an.title}&content=${an.content}&category=${an.category}&targetAudience=${an.targetAudience}&releaseDate=${an.releaseDate}&publishedBy=${an.publishedBy}&publisherEmail=${an.publisherEmail}&publishDate=${an.publishDate}">
                    <input type="hidden" name="id" value="${an.id}" />
                    <button type="submit" class="action-btn update-btn">Update</button>
                </a>
                <form action="DeleteAnnouncementServlet" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this announcement?');">
                    <input type="hidden" name="id" value="${an.id}" />
                    <button type="submit" class="action-btn delete-btn">Delete</button>
                </form>
            </td>
        </tr>
    </c:forEach>
</table>

</body>
</html>