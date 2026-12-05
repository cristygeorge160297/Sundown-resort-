package in.sr.Util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	   private static final String URL =
	            "jdbc:sqlserver://localhost:1433;"
            + "databaseName=SundownResortDB;"
	            		+"encrypt=false;"
            //+ "encrypt=true;"
            //+ "trustServerCertificate=true"
            + "loginTimeout=10;";

	    private static final String USERNAME = "user_name";

	    private static final String PASSWORD = "your_password";

	    public static Connection getConnection() throws SQLException {
			try {
				Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
			} catch (ClassNotFoundException e) {
				throw new SQLException("SQL Server JDBC Driver not found", e);
			}
			return DriverManager.getConnection(URL, USERNAME, PASSWORD);

		}
	}
