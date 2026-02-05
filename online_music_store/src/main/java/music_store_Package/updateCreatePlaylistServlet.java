package music_store_Package;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/updateCreatePlaylistServlet")
public class updateCreatePlaylistServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
        //call function
		String id = request.getParameter("id");
		String playlist_name = request.getParameter("playlist_name");
		String select_song = request.getParameter("select_song");
		String select_genre = request.getParameter("select_genre");
		String description = request.getParameter("description");
		String privacy = request.getParameter("privacy");

		boolean isTrue = createPlalyistController.updatedata(id, playlist_name, select_song, select_genre, description, privacy);

		if (isTrue) {
			//call model
			List<createPlaylistModel> createPlaylistDetails = createPlalyistController.getById(id);
			request.setAttribute("createPlaylistDetails", createPlaylistDetails);

			String alertMessage = "Data Update Successful";
			response.getWriter().println("<script>alert('" + alertMessage + "');window.location.href='createPlaylistGetAll'</script>");
		} else {
			//Setup RequestDispatcher
			RequestDispatcher dis2 = request.getRequestDispatcher("createPlaylistwrong.jsp");
			dis2.forward(request, response);
		}
	}
}
