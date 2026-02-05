package reviews;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ReviewsInsertServlet")
public class ReviewsInsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("ReviewsInsert.jsp");
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name").trim();
        String musicitem = request.getParameter("musicitem").trim();
        String reviewtitle = request.getParameter("reviewtitle").trim();
        String review = request.getParameter("review").trim();
        String ratingStr = request.getParameter("rating").trim();

        //  Empty field check
        if (name.isEmpty() || musicitem.isEmpty() || reviewtitle.isEmpty() || review.isEmpty() || ratingStr.isEmpty()) {
            response.setContentType("text/html");
            response.getWriter().println("<script>alert('All fields are required.'); window.history.back();</script>");
            return;
        }

        // Name first letter must be capital
        if (!Character.isUpperCase(name.charAt(0))) {
            response.setContentType("text/html");
            response.getWriter().println("<script>alert('First letter of Name must be capital.'); window.history.back();</script>");
            return;
        }

        // Review title first letter must be capital
        if (!Character.isUpperCase(reviewtitle.charAt(0))) {
            response.setContentType("text/html");
            response.getWriter().println("<script>alert('First letter of Review Title must be capital.'); window.history.back();</script>");
            return;
        }

        // Rating must be 1–5
        int rating;
        try {
            rating = Integer.parseInt(ratingStr);
            if (rating < 1 || rating > 5) {
                throw new NumberFormatException();
            }
        } catch (NumberFormatException e) {
            response.setContentType("text/html");
            response.getWriter().println("<script>alert('Rating must be a number between 1 and 5.'); window.history.back();</script>");
            return;
        }

        // Insert if all valid
        boolean isTrue = ReviewController.insertdata(name, musicitem, reviewtitle, review, String.valueOf(rating));

        if (isTrue) {
            response.setContentType("text/html");
            response.getWriter().println("<script>alert('Data Insert Successful'); window.location.href='GetAllReviewServlet';</script>");
        } else {
            RequestDispatcher dis2 = request.getRequestDispatcher("reviewwrong.jsp");
            dis2.forward(request, response);
        }
    }
}
