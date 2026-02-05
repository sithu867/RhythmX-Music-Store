package webpackage;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DisplayPublicServlet")
public class DisplayPublicServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("keyword");
        List<SongModel> songs;

        if (keyword != null && !keyword.trim().isEmpty()) {
            songs = SongController.searchSongsByTitle(keyword);
        } else {
            songs = SongController.getAllSong();
        }

        request.setAttribute("allSongs", songs);
      //Setup RequestDispatcher
        RequestDispatcher dispatcher = request.getRequestDispatcher("displaySongs.jsp");
        dispatcher.forward(request, response);
    }
}
