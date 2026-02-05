package announcements;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import usersignup.UserController;


@WebServlet("/InsertAnnouncementServlet")
public class InsertAnnouncementServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		 	String title = request.getParameter("title");
	        String content = request.getParameter("content");
	        String category = request.getParameter("category");
	        String target = request.getParameter("target_audience");
	        String releaseDate = request.getParameter("release_date");
	        String publishedBy = request.getParameter("published_by");
	        String publisherEmail = request.getParameter("publisher_email");
	        String publishDate = request.getParameter("publish_date");
	        
	        boolean isTrue;
			
			isTrue = AnnouncementController.insertdata(title, content, category, target, releaseDate, publishedBy, publisherEmail, publishDate);
			
			if(isTrue==true) {
				String alertMessage = "Data Inserted Successfully";
				response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='AnnouncementGetAll'</script>");
			}
			else {
				//Setup RequestDispatcher
				RequestDispatcher dis2 = request.getRequestDispatcher("Failed.jsp");
				dis2.forward(request, response);
			}
	}

}