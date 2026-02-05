package usersignup;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/DeleteProfileServlet")
public class DeleteProfileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String iduser = request.getParameter("iduser");
		
		boolean isTrue;
		isTrue =UserController.deleteUserProfile(iduser);
		
		if(isTrue==true) {
			
			String alertMessage = "Your Profile Delete Successfully";
			response.getWriter().println("<script>alert('"+alertMessage+"');"+"window.location.href='signup.jsp';</script>");
		}
		else {
			
			List<UserModel> userDetails = UserController.getById(iduser);
			request.setAttribute("userDetails", userDetails);
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("Failed.jsp");
			dispatcher.forward(request, response);
		}
	}

}
