package usersignup;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DeleteUserByAdminServlet")
public class DeleteUserByAdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String iduser = request.getParameter("iduser");

        boolean isDeleted = UserController.deleteUserProfile(iduser);

        if (isDeleted) {
            // Redirect to admin dashboard on success
            response.sendRedirect("AdminDashboardServlet");
        } else {
            // Show alert and redirect if deletion fails
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println(
                "<script>" +
                    "alert('Failed to delete user.');" +
                    "window.location.href='AdminDashboardServlet';" +
                "</script>"
            );
        }
    }
}
