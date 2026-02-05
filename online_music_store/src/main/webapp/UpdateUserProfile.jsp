<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Profile - RhythmX</title>
    <style>
    * {
      box-sizing: border-box;
    }

    body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background-image: url('images/updateup.jpg'); /* 🎵 New background */
  background-size: 100% 100%;
  background-position: center;
  background-repeat: no-repeat;
  background-attachment: fixed;
  margin: 0;
  padding: 0;
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
}
    .signup-container {
      background-color: rgba(255, 255, 255, 0.6);
      padding: 40px 35px;
      border-radius: 16px;
      box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
      width: 100%;
      max-width: 500px;
      transition: 0.3s ease;
    }

    .signup-container:hover {
      transform: translateY(-2px);
    }

    h1 {
      text-align: center;
      font-size: 28px;
      margin-bottom: 30px;
      color: #0f172a;
    }

    label {
      display: block;
      margin-bottom: 6px;
      font-weight: 600;
      font-size: 14px;
      color: #1e293b;
    }

    input[type="text"],
    input[type="email"],
    input[type="tel"],
    input[type="date"],
    input[type="password"] {
      width: 100%;
      padding: 12px;
      margin-bottom: 18px;
      border: 1px solid #d1d5db;
      border-radius: 8px;
      font-size: 14px;
      background-color: #f9fafb;
      transition: border 0.2s ease;
    }

    input:focus {
      border-color: #007bff;
      outline: none;
      background-color: #ffffff;
    }

    .error {
      color: #dc2626;
      font-size: 14px;
      margin-bottom: 12px;
      text-align: center;
    }

    button {
      width: 100%;
      padding: 14px;
      background-color: #007bff;
      color: white;
      font-size: 16px;
      font-weight: bold;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      margin-top: 10px;
      transition: background-color 0.3s ease, transform 0.2s ease;
    }

    button:hover {
      background-color: #0056b3;
      transform: translateY(-2px);
    }

    @media (max-width: 480px) {
      .signup-container {
        padding: 25px 20px;
      }

      h1 {
        font-size: 22px;
      }

      button {
        font-size: 15px;
      }
    }
    </style>
</head>
<body>
<%
    String iduser = request.getParameter("iduser");
    String firstName = request.getParameter("firstName");
    String lastName = request.getParameter("lastName");
    String userName = request.getParameter("userName");
    String email = request.getParameter("email");
    String phoneNumber = request.getParameter("phoneNumber");
    String birthDate = request.getParameter("birthDate");
    String userRole = request.getParameter("userRole");
    String password = request.getParameter("password");
%>

<div class="signup-container">
    <h1>Update your<br>Profile</h1>

    <form action="UpdateUserProfileServlet" method="post" id="signupForm">
        <div id="errorMessage" class="error"></div>

        <label for="iduser">Your ID</label>
        <input type="text" id="iduser" name="iduser" value="<%=iduser%>" readonly>

        <label for="firstName">First Name</label>
        <input type="text" id="firstName" name="firstName" value="<%=firstName%>" required>

        <label for="lastName">Last Name</label>
        <input type="text" id="lastName" name="lastName" value="<%=lastName%>" required>

        <label for="userName">User Name</label>
        <input type="text" id="userName" name="userName" value="<%=userName%>" required>

        <label for="email">Email Address</label>
        <input type="email" id="email" name="email" value="<%=email%>" required>

        <label for="phone">Phone Number</label>
        <input type="tel" id="phone" name="phoneNumber" value="<%=phoneNumber%>" pattern="[0-9]{10}" title="Enter a valid 10-digit phone number" required>

        <label for="birthDate">Birth Date</label>
        <input type="text" id="birthDate" name="birthDate" value="<%=birthDate%>" readonly>

        <label for="userRole">User Role</label>
        <input type="text" id="userRole" name="userRole" value="<%=userRole%>" readonly>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" value="<%=password%>" required minlength="6">

        <label for="confirmPassword">Confirm Password</label>
        <input type="password" id="confirmPassword" placeholder="Confirm password" required minlength="6">

        <button type="submit">Update Profile</button>
    </form>
</div>

<script>
  document.getElementById('signupForm').addEventListener('submit', function(event) {
    const password = document.getElementById('password').value;
    const confirmPassword = document.getElementById('confirmPassword').value;

    if (password !== confirmPassword) {
      alert("❗ Password and confirm password are mismatched!");
      event.preventDefault();
    }
  });
</script>
</body>
</html>
