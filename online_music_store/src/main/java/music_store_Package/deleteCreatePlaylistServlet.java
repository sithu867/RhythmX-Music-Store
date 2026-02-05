package music_store_Package;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/deleteCreatePlaylistServlet")
public class deleteCreatePlaylistServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Redirect GET requests to the list page or show an error
        response.sendRedirect("createPlaylistGetAll");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        boolean isTrue = createPlalyistController.deletedata(id); // Make sure controller name is correct

        if (isTrue) {
            String alertMessage = "Data Delete Successful";
            response.getWriter().println("<script>alert('" + alertMessage + "'); window.location.href='createPlaylistGetAll';</script>");
        } else {
            List<createPlaylistModel> createPlaylistDetails = createPlalyistController.getById(id);
            request.setAttribute("createPlaylistDetails", createPlaylistDetails);

            RequestDispatcher dispatcher = request.getRequestDispatcher("createPlaylistwrong.jsp");
            dispatcher.forward(request, response);
        }
    }
}
