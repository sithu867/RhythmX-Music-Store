<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Sign Up to Stream Music</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
    * {
      box-sizing: border-box;
    }
  
    body {
      font-family: Arial, sans-serif;
      background: linear-gradient(to right, #d0f0c0, #e0ffe0);
      margin: 0;
      padding: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
    }
  
    .signup-container {
      background-color: #ffffff;
      padding: 30px 25px;
      border-radius: 12px;
      box-shadow: 0 6px 12px rgba(0, 100, 0, 0.2);
      width: 100%;
      max-width: 400px;
      border: 2px solid #a8e6a2;
    }
  
    h1 {
      text-align: center;
      font-size: 26px;
      margin-bottom: 25px;
      color: #1a3d1f;
      line-height: 1.4;
    }
  
    label {
      display: block;
      text-align: left;
      margin-bottom: 6px;
      font-weight: bold;
      font-size: 14px;
      color: #256d1b;
    }
  
    input[type="text"],
    input[type="email"],
    input[type="tel"],
    input[type="date"],
    input[type="password"] {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: 1px solid #bdecb6;
      border-radius: 5px;
      font-size: 14px;
      background-color: #f9fff9;
    }
  
    .error {
      color: red;
      font-size: 14px;
      margin-bottom: 10px;
    }
  
    button {
      width: 100%;
      padding: 12px;
      background-color: #2f8f2f;
      color: white;
      font-size: 16px;
      border: none;
      border-radius: 6px;
      cursor: pointer;
      margin-top: 10px;
      transition: background-color 0.3s ease;
    }
  
    button:hover {
      background-color: #256d1b;
    }
  
    p {
      text-align: center;
      margin-top: 18px;
      font-size: 14px;
    }
  
    a {
      color: #2e7d32;
      text-decoration: none;
      font-weight: bold;
    }
  
    @media (max-width: 480px) {
      .signup-container {
        padding: 20px 15px;
      }
  
      h1 {
        font-size: 22px;
      }
  
      button {
        font-size: 14px;
      }
    }

 

	 body {
  		font-family: Arial, sans-serif;
  		margin: 0;
  		padding: 0;
  		background-image: url('https://www.transparenttextures.com/patterns/green-dust-and-scratches.png');
  		background-color: #1f3b4d;
  		background-size: cover;
  		background-repeat: repeat;
  		min-height: 100vh;
  		display: flex;
  		justify-content: center;
  		align-items: center;
	}

	.page-wrapper {
  		width: 90%;
  		max-width: 1000px;
  		display: flex;
  		flex-direction: column;
  		align-items: center;
	}

	.header-message {
  		font-size: 36px;
  		margin-bottom: 35px;
  		color: #1a4f1a;
  		font-weight: 800;
  		font-family:Verdana, Geneva, Tahoma, sans-serif;
  		text-align: center;
  		padding: 15px;
  		background: #e3f9e5;
  		border: 2px solid #a8e6a2;
  		border-radius: 10px;
  		box-shadow: 0 4px 8px rgba(0, 100, 0, 0.1);
	}

	.signup-container {
  		background-color: white;
 	 	padding: 30px 25px;
  		border-radius: 12px;
  		box-shadow: 0 6px 12px rgba(0, 100, 0, 0.2);
  		width: 100%;
  		max-width: 450px;
  		border: 2px solid #a8e6a2;
  		position: relative;
  		z-index: 1;
	}

  </style>
  
</head>
<body>

  <div class="page-wrapper">
    <div class="header-message">
      🎵 <span>Welcome to <strong>RhthymX</strong></span>
    </div>

  <div class="signup-container">

    
    <h1>Sign Up to<br>Stream Music</h1>

    <form action="UserInsertServlet" method="post" id="signupForm">
      <div id="errorMessage" class="error"></div>

      <label for="firstName">First Name</label>
      <input type="text" id="firstName" name="firstName" placeholder="First Name" required>

      <label for="lastName">Last Name</label>
      <input type="text" id="lastName" name="lastName" placeholder="Last Name" required>

      <label for="userName">User Name</label>
      <input type="text" id="userName" name="userName" placeholder="User Name" required>

      <label for="email">Email Address</label>
      <input type="email" id="email" name="email" placeholder="Email Address" pattern="[a-zA-Z0-9._%+-]+@gmail\.com" required>

      <label for="phone">Phone Number</label>
      <input type="tel" id="phone" name="phoneNumber" placeholder="Phone Number" pattern="[0-9]{10}" title="Enter a valid 10-digit phone number" required>

      <label for="birthDate">Birth Date</label>
      <input type="date" id="birthDate" name="birthDate" required>
      
      <label>User Role</label>
		<div style="margin-bottom: 15px;">
  	  <label><input type="radio" name="userRole" value="Listener" required> Listener</label>
      <label><input type="radio" name="userRole" value="Artist"> Artist</label>
      <!--  <label><input type="radio" name="userRole" value="Admin"> Admin</label>-->
		</div>

      <label for="password">Password</label>
      <input type="password" id="password" name="password" placeholder="Password" required minlength="6">

      <label for="confirmPassword">Confirm Password</label>
      <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm Password" required minlength="6">

      <button type="submit">Sign Up</button>
    </form>

    <p>Already have an account? <a href="Login.jsp">Log in</a></p>
    
  </div>

  <script>
  
  	//Password mismatch
    document.getElementById('signupForm').addEventListener('submit', function(event) {
      const password = document.getElementById('password').value;
      const confirmPassword = document.getElementById('confirmPassword').value;
      const errorDiv = document.getElementById('errorMessage');

      if (password !== confirmPassword) {
        errorDiv.textContent = "Passwords do not match!";
        event.preventDefault(); // Stop form submission
      } else {
        errorDiv.textContent = "";
      }
    });
    
  	//Birthdate Validation
    window.addEventListener('DOMContentLoaded', function () {
        const birthDateInput = document.getElementById('birthDate');
        const today = new Date().toISOString().split('T')[0];

        // Set max attribute to prevent future dates from being picked via UI
        birthDateInput.setAttribute('max', today);

        // Validate on form submit
        document.getElementById('signupForm').addEventListener('submit', function(event) {
          const birthDate = birthDateInput.value;
          const errorDiv = document.getElementById('errorMessage');

          if (birthDate > today) {
            errorDiv.textContent = "Birth date cannot be in the future.";
            event.preventDefault();//stop submission
          } else {
            errorDiv.textContent = "";
          }
        });
      });
  
  </script>

</body>
</html>