package in.sr.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;

import in.sr.Model.Report;
import in.sr.Util.DBConnection;

public class ReportDAO {
	 public Report getDashboardReport() {

	        String sql =
	            "{CALL admin_getDashboardReport()}";

	        Report report = new Report();

	        try (
	            Connection con = DBConnection.getConnection();
	            CallableStatement cs = con.prepareCall(sql)
	        ) {

	            boolean hasResult = cs.execute();

	            // Customer Statistics
	            if (hasResult) {

	                try (ResultSet rs = cs.getResultSet()) {

	                    if (rs.next()) {

	                        report.setTotalCustomers(
	                            rs.getInt("total_customers")
	                        );

	                        report.setActiveCustomers(
	                            rs.getInt("active_customers")
	                        );

	                        report.setInactiveCustomers(
	                            rs.getInt("inactive_customers")
	                        );
	                    }
	                }
	            }


	            // Booking Statistics
	            hasResult = cs.getMoreResults();

	            if (hasResult) {

	                try (ResultSet rs = cs.getResultSet()) {

	                    if (rs.next()) {

	                        report.setTotalBookings(
	                            rs.getInt("total_bookings")
	                        );

	                        report.setPendingBookings(
	                            rs.getInt("pending_bookings")
	                        );

	                        report.setConfirmedBookings(
	                            rs.getInt("confirmed_bookings")
	                        );

	                        report.setCompletedBookings(
	                            rs.getInt("completed_bookings")
	                        );

	                        report.setCancelledBookings(
	                            rs.getInt("cancelled_bookings")
	                        );
	                    }
	                }
	            }


	            // Billing Statistics
	            hasResult = cs.getMoreResults();

	            if (hasResult) {

	                try (ResultSet rs = cs.getResultSet()) {

	                    if (rs.next()) {

	                        report.setTotalBills(
	                            rs.getInt("total_bills")
	                        );

	                        report.setPaidBills(
	                            rs.getInt("paid_bills")
	                        );

	                        report.setPendingBills(
	                            rs.getInt("pending_bills")
	                        );

	                        report.setFailedBills(
	                            rs.getInt("failed_bills")
	                        );

	                        report.setTotalRevenue(
	                            rs.getDouble("total_revenue")
	                        );
	                    }
	                }
	            }


	            // Service Request Statistics
	            hasResult = cs.getMoreResults();

	            if (hasResult) {

	                try (ResultSet rs = cs.getResultSet()) {

	                    if (rs.next()) {

	                        report.setTotalRequests(
	                            rs.getInt("total_requests")
	                        );

	                        report.setPendingRequests(
	                            rs.getInt("pending_requests")
	                        );

	                        report.setInProgressRequests(
	                            rs.getInt("in_progress_requests")
	                        );

	                        report.setCompletedRequests(
	                            rs.getInt("completed_requests")
	                        );

	                        report.setCancelledRequests(
	                            rs.getInt("cancelled_requests")
	                        );
	                    }
	                }
	            }

	        } catch (Exception e) {

	            e.printStackTrace();
	        }

	        return report;
	    }
}
