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

@WebServlet("/adminFeedback")
public class AdminFeedbackServlet extends HttpServlet {

    private FeedbackDAO feedbackDAO;

    @Override
    public void init() {
        feedbackDAO = new FeedbackDAO();
    }


    // Display all customer feedback
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Feedback> feedbackList =
                feedbackDAO.getAllFeedback();


        request.setAttribute(
                "feedbackList",
                feedbackList
        );


        request.getRequestDispatcher(
                "/adminFeedback.jsp")
               .forward(request, response);
    }
}
