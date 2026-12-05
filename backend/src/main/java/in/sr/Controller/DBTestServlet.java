package in.sr.Controller;

import java.io.IOException;
import java.sql.Connection;

import in.sr.Util.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/dbtext")
public class DBTestServlet extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html");

        try (Connection con = DBConnection.getConnection()) {

            response.getWriter().println(
                "<h1>Database Connected Successfully</h1>"
            );

        } catch (Exception e) {

            response.getWriter().println(
                "<h1>Database Connection Failed</h1>"
            );

            response.getWriter().println(
                "<p>" + e.getMessage() + "</p>"
            );
            e.printStackTrace();
        }
      
	}
}
