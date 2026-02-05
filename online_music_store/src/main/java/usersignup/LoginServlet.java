package usersignup;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String Email = request.getParameter("email");
		String Password = request.getParameter("password");
		
		try {
			List<UserModel> userlogin = UserController.loginValidate(Email, Password);
			if(userlogin!=null && !userlogin.isEmpty()) {
				
				UserModel user = userlogin.get(0);
				request.getSession().setAttribute("user", user);
				
				//  Role-based redirection
	            String role = user.getUserRole();
	            if ("admin".equalsIgnoreCase(role)) {
	                response.sendRedirect("AdminDashboardServlet");
	            } else if ("artist".equalsIgnoreCase(role)) {
	                response.sendRedirect("insert.jsp");
	            } else {
	                response.sendRedirect("Home.jsp");
	            }
			   
				//String alertMessage = "Login Successfull";
				//response.getWriter().println("<script>alert('"+alertMessage+"'); window.location.href='UserProfile.jsp'</script>");
			}
			else {
				String alertMessage = "Invalid Credentials, please try again";
				response.getWriter().println("<script>alert('"+alertMessage+"'); window.location.href='Login.jsp'</script>");
			}
			
		
		}catch (Exception e) {
			e.printStackTrace();
		}
		
	}

}
