package in.sr.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;

import in.sr.Model.Customer;
import in.sr.Util.DBConnection;

public class CustomerLoginDAO {

	public Customer loginCustomer(String email) {

        String sql = "{CALL cus_login(?)}";

        Customer customer = null;

        try (
            Connection con = DBConnection.getConnection();
            CallableStatement cs = con.prepareCall(sql)
        ) {

            cs.setString(1, email);

            boolean hasResult = cs.execute();

            if (hasResult) {

                try (ResultSet rs = cs.getResultSet()) {

                    if (rs.next()) {

						customer = new Customer();

						customer.setCustomerId(rs.getInt("customer_id"));
						customer.setCustomerName(rs.getString("customer_name"));
						customer.setEmail(rs.getString("email"));
						customer.setPassword(rs.getString("password"));
						customer.setStatus(rs.getString("status"));
                    }
                }
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return customer;
    }
}   
