package in.sr.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import in.sr.Model.Feedback;
import in.sr.Util.DBConnection;

public class FeedbackDAO {
	// Create Feedback
	public String createFeedback(int customerId, int rating, String comments) {

		String sql = "{CALL cus_createFeedback(?, ?, ?)}";

		try (Connection con = DBConnection.getConnection(); CallableStatement cs = con.prepareCall(sql)) {

			cs.setInt(1, customerId);
			cs.setInt(2, rating);
			cs.setString(3, comments);

			boolean hasResult = cs.execute();

			if (hasResult) {

				try (ResultSet rs = cs.getResultSet()) {

					if (rs.next()) {
						return rs.getString("result");
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return "FAILED";
	}

	// Get Customer's Feedback
	public List<Feedback> getMyFeedback(int customerId) {

		String sql = "{CALL cus_getMyFeedback(?)}";

		List<Feedback> feedbackList = new ArrayList<>();

		try (Connection con = DBConnection.getConnection(); CallableStatement cs = con.prepareCall(sql)) {

			cs.setInt(1, customerId);

			boolean hasResult = cs.execute();

			if (hasResult) {

				try (ResultSet rs = cs.getResultSet()) {

					while (rs.next()) {

						Feedback feedback = new Feedback();

						feedback.setFeedbackId(rs.getInt("feedback_id"));

						feedback.setRating(rs.getInt("rating"));

						feedback.setComments(rs.getString("comments"));

						feedback.setFeedbackDate(rs.getTimestamp("feedback_date"));

						feedbackList.add(feedback);
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return feedbackList;
	}
	
	// Get All Feedback for Admin
	public List<Feedback> getAllFeedback() {

		String sql = "{CALL admin_getAllFeedback()}";

		List<Feedback> feedbackList = new ArrayList<>();

		try (Connection con = DBConnection.getConnection(); CallableStatement cs = con.prepareCall(sql)) {

			boolean hasResult = cs.execute();

			if (hasResult) {

				try (ResultSet rs = cs.getResultSet()) {

					while (rs.next()) {

						Feedback feedback = new Feedback();

						feedback.setFeedbackId(rs.getInt("feedback_id"));

						feedback.setCustomerId(rs.getInt("customer_id"));

						feedback.setCustomerName(rs.getString("customer_name"));

						feedback.setRating(rs.getInt("rating"));

						feedback.setComments(rs.getString("comments"));

						feedback.setFeedbackDate(rs.getTimestamp("feedback_date"));

						feedbackList.add(feedback);
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return feedbackList;
	}
}
