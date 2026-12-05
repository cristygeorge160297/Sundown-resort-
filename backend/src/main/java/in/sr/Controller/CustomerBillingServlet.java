package in.sr.Controller;

import java.io.IOException;
import java.util.List;

import in.sr.DAO.BillDAO;
import in.sr.Model.Bill;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/customerBilling")
public class CustomerBillingServlet extends HttpServlet {

    private BillDAO billDAO;

    @Override
    public void init() {
        billDAO = new BillDAO();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("customerId") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        int customerId =
                (Integer) session.getAttribute("customerId");

        List<Bill> bills =
                billDAO.getMyBills(customerId);

        request.setAttribute("bills", bills);

        request.getRequestDispatcher(
                "/customerBilling.jsp")
               .forward(request, response);
    }
}
