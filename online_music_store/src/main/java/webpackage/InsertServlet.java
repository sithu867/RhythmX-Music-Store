package webpackage;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/InsertServlet")
public class InsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String genre = request.getParameter("genre");
        String duration = request.getParameter("duration");
        String song_description = request.getParameter("song_description");
        String artistIdStr = request.getParameter("artist_id");

        int artist_id = 0;
        try {
            artist_id = Integer.parseInt(artistIdStr);
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.setContentType("text/html");
            response.getWriter().println("<script>alert('Invalid artist ID'); history.back();</script>");
            return;
        }

        boolean isTrue = SongController.insertdata(title, genre, duration, song_description, artist_id);

        response.setContentType("text/html");
        if (isTrue == true) {
        	if (isTrue) {
        	    response.setContentType("text/html");
        	    response.getWriter().println("<script>alert('Song inserted successfully!'); window.location='GetAllServlet';</script>");
        	} else {
        	    response.setContentType("text/html");
        	    response.getWriter().println("<script>alert('Insert failed! Please try again.'); history.back();</script>");
        	}

        } else {
            // Insert failed, show alert and go back
            response.getWriter().println("<script>alert('Insert failed! Please try again.'); history.back();</script>");
        }
    }
}
