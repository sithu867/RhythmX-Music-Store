<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>RhythmX - Admin Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.unsplash.com/photo-1511376777868-611b54f68947');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            padding: 0;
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

        .content-container {
            background-color: rgba(255, 255, 255, 0.9);
            padding: 30px;
            border-radius: 12px;
            max-width: 1100px;
            margin: 40px auto;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.3);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        button {
            background-color: #e53935;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background-color: #d32f2f;
        }
        
        #searchInput {
    		width: 300px;
    		padding: 10px 15px;
    		font-size: 16px;
    		border: 1px solid #ccc;
    		border-radius: 8px;
    		box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
    		display: block;
    		margin: 0 auto 20px auto;
    		outline: none;
    		transition: border-color 0.3s, box-shadow 0.3s;
		}

		#searchInput:focus {
    		border-color: #007bff;
    		box-shadow: 0 0 8px rgba(0, 123, 255, 0.3);
		}
        
    </style>
</head>
<body>

<div class="navbar">
    <div class="logo">RhythmX Admin</div>
    <div class="nav-links">
    	<a href="#">Manage Users</a>
        <a href="AnnouncementInsert.jsp">Create Announcements</a>
        <a href="AnnouncementGetAll">Announcements</a>
    </div>
</div>



<div class="content-container">
    <h2>🎧 RhythmX Admin Dashboard - Registered Users</h2>
    
    <br>
    <input type="text" id="searchInput" placeholder="Search.." >
    <br><br>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Username</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>DOB</th>
                <th>Role</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="user" items="${userList}">
                <tr>
                    <td>${user.iduser}</td>
                    <td>${user.userName}</td>
                    <td>${user.firstName} ${user.lastName}</td>
                    <td>${user.email}</td>
                    <td>${user.phoneNumber}</td>
                    <td>${user.birthDate}</td>
                    <td>${user.userRole}</td>
                    <td>
                        <form action="DeleteUserByAdminServlet" method="post" onsubmit="return confirm('Are you sure you want to delete this user?');">
                            <input type="hidden" name="iduser" value="${user.iduser}" />
                            <button type="submit">Delete</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<script>

function filterTable() {
    var input, filter, table, tr, td, i, j, txtValue;
    input = document.getElementById("searchInput");
    filter = input.value.toUpperCase();
    table = document.querySelector("table");
    tr = table.getElementsByTagName("tr");

    for (i = 1; i < tr.length; i++) { 
        td = tr[i].getElementsByTagName("td");
        let rowMatch = false;

        for (j = 0; j < td.length; j++) {
            if (td[j]) {
                txtValue = td[j].textContent || td[j].innerText;
                if (txtValue.toUpperCase().indexOf(filter) > -1) {
                    rowMatch = true;
                    break;
                }
            }
        }

        tr[i].style.display = rowMatch ? "" : "none";
    }
}

document.getElementById("searchInput").addEventListener("input", filterTable);
</script>


</body>
</html>