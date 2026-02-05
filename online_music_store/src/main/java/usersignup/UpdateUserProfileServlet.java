package usersignup;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateUserProfileServlet")
public class UpdateUserProfileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String iduser = request.getParameter("iduser");
		String firstName = request.getParameter("firstName");
		String lastName = request.getParameter("lastName");
		String userName = request.getParameter("userName");
		String email = request.getParameter("email");
		String phoneNumber = request.getParameter("phoneNumber");
		String birthDate = request.getParameter("birthDate");
		String userRole = request.getParameter("userRole");
		String password = request.getParameter("password");
		
		boolean isTrue;
		isTrue = UserController.updateProfile(iduser, firstName, lastName, userName, email, phoneNumber, birthDate,userRole, password);
		
		if(isTrue==true) {
			////call model
			List<UserModel> userdetails = UserController.getById(iduser);
			request.setAttribute("userdetails", userdetails);
			
			String alertMessage = "Data Updated Successfully";
			response.getWriter().println("<script> alert('"+alertMessage+"');window.location.href='Login.jsp'</script>");
		}
		else {
			//Setup RequestDispatcher
			RequestDispatcher dis2 = request.getRequestDispatcher("Failed.jsp");
			dis2.forward(request, response);
		}
	}

}
