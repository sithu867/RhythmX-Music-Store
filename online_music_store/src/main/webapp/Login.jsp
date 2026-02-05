<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Log In</title>
<style>
  * {
    box-sizing: border-box;
  }

  body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-image: url('https://images.unsplash.com/photo-1511379938547-c1f69419868d'); /* 🎵 Music background */
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    margin: 0;
    padding: 0;
  }

  .header {
    font-size: 38px;
    font-weight: bold;
    color: #ffffff;
    text-align: center;
    padding: 30px 0 10px 0;
    background-color: rgba(0, 0, 0, 0.5); /* Overlay for better text visibility */
    text-shadow: 2px 2px 8px #000;
  }

  .login-wrapper {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: calc(100vh - 100px);
  }

  .login-container {
    background-color: rgba(255, 255, 255, 0.95);
    padding: 40px 35px;
    border-radius: 18px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    max-width: 400px;
    width: 100%;
    text-align: center;
    animation: fadeIn 0.7s ease-in-out;
  }

  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(-20px); }
    to { opacity: 1; transform: translateY(0); }
  }

  .login-container h1 {
    font-size: 28px;
    color: #142b46;
    margin-bottom: 25px;
  }

  label {
    display: block;
    text-align: left;
    margin-bottom: 6px;
    font-weight: 600;
    font-size: 14px;
    color: #1e293b;
  }

  input[type="text"],
  input[type="password"] {
    width: 100%;
    padding: 12px;
    margin-bottom: 18px;
    border: 1px solid #cbd5e1;
    border-radius: 10px;
    font-size: 14px;
    background-color: #f9fafb;
    transition: border-color 0.3s ease, box-shadow 0.3s ease;
  }

  input[type="text"]:focus,
  input[type="password"]:focus {
    border-color: #007bff;
    box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.2);
    outline: none;
    background-color: #ffffff;
  }

  button {
    width: 100%;
    padding: 14px;
    font-size: 15px;
    font-weight: bold;
    background-color: #142b46;
    color: white;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    transition: all 0.3s ease;
  }

  button:hover {
    background-color: #0f1e34;
    transform: translateY(-2px);
    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
  }

  .signup {
    margin-top: 20px;
    font-size: 14px;
  }

  .signup a {
    color: #007bff;
    font-weight: bold;
    text-decoration: none;
  }

  .signup a:hover {
    text-decoration: underline;
  }

  @media (max-width: 480px) {
    .login-container {
      padding: 30px 20px;
    }

    .login-container h1 {
      font-size: 24px;
    }

    button {
      font-size: 14px;
    }
  }
</style>
</head>
<body>

<div class="header">🎶 RhythmX 🎶</div>

<div class="login-wrapper">
  <div class="login-container">
    <form action="LoginServlet" method="post">
      <h1>Log In</h1>
      <label for="email">Email</label>
      <input type="text" id="username" name="email" required>

      <label for="password">Password</label>
      <input type="password" id="password" name="password" required>

      <button type="submit">Log In</button>
    </form>

    <div class="signup">
      Don’t have an account? <a href="signup.jsp">Create account</a>
    </div>
  </div>
</div>

</body>
</html>
