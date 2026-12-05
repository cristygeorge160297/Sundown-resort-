package in.sr.Controller;

import java.io.IOException;
import java.util.List;

import in.sr.DAO.FeedbackDAO;
import in.sr.Model.Feedback;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/customerFeedback")
public class CustomerFeedbackServlet extends HttpServlet {

	private FeedbackDAO feedbackDAO;

	@Override
	public void init() {
		feedbackDAO = new FeedbackDAO();
	}

	// Display feedback page
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("customerId") == null) {

			response.sendRedirect("login.jsp");
			return;
		}

		int customerId = (Integer) session.getAttribute("customerId");

		List<Feedback> feedbackList = feedbackDAO.getMyFeedback(customerId);

		request.setAttribute("feedbackList", feedbackList);

		request.getRequestDispatcher("/customerFeedback.jsp").forward(request, response);
	}

	// Submit feedback
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("customerId") == null) {

			response.sendRedirect("login.jsp");
			return;
		}

		int customerId = (Integer) session.getAttribute("customerId");

		String ratingValue = request.getParameter("rating");

		String comments = request.getParameter("comments");

		try {

			int rating = Integer.parseInt(ratingValue);

			String result = feedbackDAO.createFeedback(customerId, rating, comments);

			if ("SUCCESS".equals(result)) {

				response.sendRedirect("customerFeedback?success=created");

			} else if ("INVALID_RATING".equals(result)) {

				response.sendRedirect("customerFeedback?error=rating");

			} else {

				response.sendRedirect("customerFeedback?error=failed");
			}

		} catch (Exception e) {

			e.printStackTrace();

			response.sendRedirect("customerFeedback?error=failed");
		}
	}
}
