package usersignup;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UserInsertServlet")
public class UserInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String FirstName = request.getParameter("firstName");
		String LastName = request.getParameter("lastName");
		String UserName = request.getParameter("userName");
		String Email = request.getParameter("email");
		String PhoneNumber = request.getParameter("phoneNumber");
		String BirthDate = request.getParameter("birthDate");
		String UserRole = request.getParameter("userRole");
		String Password = request.getParameter("password");
		
		//Validate Email
		if (Email == null || !Email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
		    
		    System.out.println("Invalid email address.");
		}
		
		boolean isTrue;
		
		isTrue = UserController.insertdata(FirstName, LastName, UserName, Email, PhoneNumber, BirthDate, UserRole, Password);
		
		if(isTrue==true) {
			String alertMessage = "You are Signed up Successfully";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='Login.jsp'</script>");//Login.jsp
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("Signupfailed.jsp");
			dis2.forward(request, response);
		}
	}

}