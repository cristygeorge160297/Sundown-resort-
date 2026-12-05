package in.sr.Controller;

import java.io.IOException;

import in.sr.DAO.BillDAO;
import in.sr.Model.Bill;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminBilling")
public class AdminBillingServlet extends HttpServlet {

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

        try {

            // Get all bills
            java.util.List<Bill> bills =billDAO.getAllBills();

            request.setAttribute("bills", bills);

            request.getRequestDispatcher("/adminBilling.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                "adminDashboard.jsp"
            );
        }
    }
    @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String action = request.getParameter("action");

		// Generate Bill
		if ("CREATE".equals(action)) {

			String bookingId = request.getParameter("bookingId");

			try {

				int bookingIdValue = Integer.parseInt(bookingId);

				String result = billDAO.createBill(bookingIdValue);

				if ("SUCCESS".equals(result)) {
					response.sendRedirect("adminBilling?success=created");

				} else if ("BOOKING_NOT_FOUND".equals(result)) {
					response.sendRedirect("adminBilling?error=booking");

				} else if ("BOOKING_NOT_CONFIRMED".equals(result)) {
					response.sendRedirect("adminBilling?error=notconfirmed");

				} else if ("BILL_ALREADY_EXISTS".equals(result)) {
					response.sendRedirect("adminBilling?error=exists");

				} else {
				 	response.sendRedirect("adminBilling?error=failed");
				}

			} catch (Exception e) {
				e.printStackTrace();

				response.sendRedirect("adminBilling?error=failed");
			}
			return;
		}

		// Update Payment
		if ("UPDATE_PAYMENT".equals(action)) {

			String billId = request.getParameter("billId");

			String paymentStatus = request.getParameter("paymentStatus");

			String paymentMethod = request.getParameter("paymentMethod");

			try {

				int billIdValue = Integer.parseInt(billId);

				String result = billDAO.updatePayment(billIdValue, paymentStatus, paymentMethod);

				if ("SUCCESS".equals(result)) {
					response.sendRedirect("adminBilling?success=payment");

				} else {
					response.sendRedirect("adminBilling?error=payment");
				}

			} catch (Exception e) {
				e.printStackTrace();
				response.sendRedirect("adminBilling?error=payment");
			}
			return;
		}
		response.sendRedirect("adminBilling");
	}
}
