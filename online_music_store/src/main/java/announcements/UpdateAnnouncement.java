package announcements;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateAnnouncement")
public class UpdateAnnouncement extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
  

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String anid = request.getParameter("anid");
		String title = request.getParameter("title");
        String content = request.getParameter("content");
        String category = request.getParameter("category");
        String target = request.getParameter("target_audience");
        String releaseDate = request.getParameter("release_date");
        String publishedBy = request.getParameter("published_by");
        String publisherEmail = request.getParameter("publisher_email");
        String publishDate = request.getParameter("publish_date");
        
        boolean isTrue;
        isTrue = AnnouncementController.updateAnnouncement(anid, title, content, category, target, releaseDate, publishedBy, publisherEmail, publishDate);
        
        if(isTrue==true) {
        	List<AnnouncementModel> announcement = AnnouncementController.getById(anid);
        	request.setAttribute("announcement", announcement);
        	
			String alertMessage = "Data Updated Successfully";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='AnnouncementGetAll'</script>");
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("Failed.jsp");
			dis2.forward(request, response);
		}
	}

}