package in.sr.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import in.sr.Model.ServiceRequest;
import in.sr.Util.DBConnection;

public class ServiceRequestDAO {


	// Create service request
	public String createServiceRequest(int customerId, String serviceType, String description) {

		String sql = "{CALL cus_createServiceRequest(?, ?, ?)}";

		try (Connection con = DBConnection.getConnection(); CallableStatement cs = con.prepareCall(sql)) {

			cs.setInt(1, customerId);
			cs.setString(2, serviceType);
			cs.setString(3, description);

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

	// Get customer's service requests
	public List<ServiceRequest> getMyServiceRequests(int customerId) {

		String sql = "{CALL cus_getMyServiceRequests(?)}";

		List<ServiceRequest> requests = new ArrayList<>();

		try (Connection con = DBConnection.getConnection(); CallableStatement cs = con.prepareCall(sql)) {

			cs.setInt(1, customerId);

			boolean hasResult = cs.execute();

			if (hasResult) {

				try (ResultSet rs = cs.getResultSet()) {

					while (rs.next()) {

						ServiceRequest request = new ServiceRequest();

						request.setRequestId(rs.getInt("request_id"));
						request.setServiceType(rs.getString("service_type"));
						request.setDescription(rs.getString("description"));
						request.setStatus(rs.getString("status"));
						request.setRequestDate(rs.getTimestamp("request_date"));
						request.setCompletedDate(rs.getTimestamp("completed_date"));
						requests.add(request);
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return requests;
	}

	// Get all service requests for admin
	public List<ServiceRequest> getAllServiceRequests() {

		String sql = "{CALL admin_getAllServiceRequests()}";

		List<ServiceRequest> requests = new ArrayList<>();

		try (Connection con = DBConnection.getConnection(); CallableStatement cs = con.prepareCall(sql)) {

			boolean hasResult = cs.execute();

			if (hasResult) {

				try (ResultSet rs = cs.getResultSet()) {

					while (rs.next()) {

						ServiceRequest request = new ServiceRequest();

						request.setRequestId(rs.getInt("request_id"));
						request.setCustomerId(rs.getInt("customer_id"));
						request.setCustomerName(rs.getString("customer_name"));
						request.setCustomerEmail(rs.getString("email"));
						request.setServiceType(rs.getString("service_type"));
						request.setDescription(rs.getString("description"));
						request.setStatus(rs.getString("status"));
						request.setRequestDate(rs.getTimestamp("request_date"));
						request.setCompletedDate(rs.getTimestamp("completed_date"));
						requests.add(request);
					}
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return requests;
	}

	// Update service request status
	public String updateServiceRequest(int requestId, String status) {

		String sql = "{CALL admin_updateServiceRequest(?, ?)}";

		try (Connection con = DBConnection.getConnection(); CallableStatement cs = con.prepareCall(sql)) {

			cs.setInt(1, requestId);
			cs.setString(2, status);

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
}
