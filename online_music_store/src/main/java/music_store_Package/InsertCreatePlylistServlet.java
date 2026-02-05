package music_store_Package;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/InsertCreatePlylistServlet")
public class InsertCreatePlylistServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// Retrieve and trim inputs
		String playlist_name = request.getParameter("playlist_name").trim();
		String select_song = request.getParameter("select_song").trim();
		String select_genre = request.getParameter("select_genre");
		String description = request.getParameter("description").trim();
		String privacy = request.getParameter("privacy");

		// Server-side validations
		if (!playlist_name.matches("^[A-Za-z0-9 ]{3,30}$")) {
			response.getWriter().println("<script>alert('Invalid Playlist Name. Use 3–30 letters/numbers.'); window.history.back();</script>");
			return;
		}

		if (description.length() > 1000) {
			response.getWriter().println("<script>alert('Description too long. Max 1000 characters.'); window.history.back();</script>");
			return;
		}

		// Corrected class name here
		boolean isDuplicate = createPlalyistController.isPlaylistNameExists(playlist_name);
		if (isDuplicate) {
			response.getWriter().println("<script>alert('Playlist name already exists.'); window.history.back();</script>");
			return;
		}

		// Insert into DB if all validations pass
		boolean isTrue = createPlalyistController.insertdata(playlist_name, select_song, select_genre, description, privacy);

		if (isTrue) {
			response.getWriter().println("<script>alert('Data Insert Successful'); window.location.href='createPlaylistGetAll';</script>");
		} else {
			RequestDispatcher dis2 = request.getRequestDispatcher("createPlaylistwrong.jsp");
			dis2.forward(request, response);
		}
	}
}