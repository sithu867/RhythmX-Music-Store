package webpackage;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet({"/UpdateServlet"})
public class UpdateServlet extends HttpServlet {
   private static final long serialVersionUID = 1L;

   protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
      String sidStr = request.getParameter("sid");
      String title = request.getParameter("title");
      String genre = request.getParameter("genre");
      String duration = request.getParameter("duration");
      String song_description = request.getParameter("song_description");
      String artistStr = request.getParameter("artist_id");
      if (sidStr != null && !sidStr.trim().isEmpty() && artistStr != null && !artistStr.trim().isEmpty()) {
         int sid;
         int artist_id;
         try {
            sid = Integer.parseInt(sidStr);
            artist_id = Integer.parseInt(artistStr);
         } catch (NumberFormatException var13) {
            response.sendError(400, "Invalid ID format.");
            return;
         }

         boolean isTrue = SongController.updatedata(sid, title, genre, duration, song_description, artist_id);
         System.out.println("Update result: " + isTrue);
         if (isTrue) {
            response.sendRedirect("GetAllServlet?status=updated");
         } else {
            request.setAttribute("error", "Update failed. Please try again.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("update.jsp");
            dispatcher.forward(request, response);
         }

      } else {
         response.sendError(400, "Missing song ID or artist ID.");
      }
   }

   protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
      response.sendRedirect("display.jsp");
   }
}