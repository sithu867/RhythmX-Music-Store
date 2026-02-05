package webpackage;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({"/DeleteServlet"})
public class DeleteServlet extends HttpServlet {
   private static final long serialVersionUID = 1L;

   protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
      String sid = request.getParameter("sid");
      Integer artist_id = (Integer)request.getSession().getAttribute("artist_id");
      if (sid != null && !sid.isEmpty()) {
         System.out.println("SID to delete: " + sid);
         boolean isTrue = SongController.deletedata(sid);
         if (isTrue) {
            String context = request.getContextPath();
            response.setContentType("text/html");
            response.getWriter().println("<script type='text/javascript'>");
            response.getWriter().println("alert('Song deleted successfully!');");
            response.getWriter().println("window.location = '" + context + "/GetAllServlet';");
            response.getWriter().println("</script>");
         } else {
        	 //Call model
            List<SongModel> songdetails = SongController.getById(sid);
            request.setAttribute("songDetails", songdetails);
            
          //Setup RequestDispatcher
            RequestDispatcher dis = request.getRequestDispatcher("wrong.jsp");
            dis.forward(request, response);
         }

      } else {
         response.setContentType("text/html");
         response.getWriter().println("<script>alert('Invalid song ID!'); window.location='GetAllServlet';</script>");
      }
   }

   protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
      this.doGet(request, response);
   }
}