package in.sr.DAO;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;

import in.sr.Model.Admin;
import in.sr.Util.DBConnection;

public class AdminLoginDAO {
	public Admin loginAdmin(String email) {

        String sql = "{CALL admin_login(?)}";

        Admin admin = null;

        try (
            Connection con = DBConnection.getConnection();
            CallableStatement cs = con.prepareCall(sql)
        ) {

            cs.setString(1, email);

            boolean hasResult = cs.execute();

            if (hasResult) {

                try (ResultSet rs = cs.getResultSet()) {

                    if (rs.next()) {

                        admin = new Admin();

						admin.setAdminId(rs.getInt("admin_id"));
						admin.setAdminName(rs.getString("admin_name"));
						admin.setEmail(rs.getString("email"));
						admin.setPassword(rs.getString("password"));
						admin.setStatus(rs.getString("status"));
					}
                }
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return admin;
	}
}
