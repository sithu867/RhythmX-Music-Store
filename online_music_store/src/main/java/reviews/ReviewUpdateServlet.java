package reviews;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ReviewUpdateServlet")
public class ReviewUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Optional: Log for debugging
        System.out.println("GET method called");

        // Redirect user to a safe page
        response.sendRedirect("GetAllReviewServlet");
    }

    // Handles POST requests (form submission)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get parameters from the request
        String reviewid = request.getParameter("reviewid");
        String name = request.getParameter("name");
        String musicitem = request.getParameter("musicitem");
        String reviewtitle = request.getParameter("reviewtitle");
        String review = request.getParameter("review");
        String rating = request.getParameter("rating");

        // Update the review in the database
        boolean isTrue = ReviewController.updatedata(reviewid, name, musicitem, reviewtitle, review, rating);

        if (isTrue) {
            // If successful, show success alert and redirect
            List<ReviewModel> review_details = ReviewController.getById(reviewid);
            request.setAttribute("review_details", review_details);

            response.setContentType("text/html");
            response.getWriter().println("<script type='text/javascript'>");
            response.getWriter().println("alert('Data Update Successful');");
            response.getWriter().println("window.location = 'GetAllReviewServlet';");
            response.getWriter().println("</script>");
        } else {
            // If failed, forward to error page
            RequestDispatcher dis2 = request.getRequestDispatcher("reviewwrong.jsp");
            dis2.forward(request, response);
        }
    }
}
