package reviews;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ReviewDeleteServlet")
public class ReviewDeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        //  Redirect to all reviews or error page
        response.sendRedirect("GetAllReviewServlet");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String reviewid = request.getParameter("reviewid");
        boolean isTrue = ReviewController.deletedata(reviewid);

        if (isTrue) {
            String alertMessage = "Data Delete Successful";
            response.setContentType("text/html");
            response.getWriter().println("<script>alert('" + alertMessage + "'); window.location.href='GetAllReviewServlet';</script>");
        } else {
            List<ReviewModel> review_details = ReviewController.getById(reviewid);
            request.setAttribute("review_details", review_details);
            RequestDispatcher dispatcher = request.getRequestDispatcher("reviewwrong.jsp");
            dispatcher.forward(request, response);
        }
    }
}
