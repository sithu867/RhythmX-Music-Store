package reviews;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/GetAllReviewServlet")
public class GetAllReviewServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
	
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//call model
		List <ReviewModel> allReviews = ReviewController.getAllreview_details();
		request.setAttribute("allReviews", allReviews);
		
		//Setup RequestDispatcher
		RequestDispatcher dispatcher = request.getRequestDispatcher("ReviewDisplay.jsp");
		dispatcher.forward(request, response);
		
}
protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request,response);
	}
}
