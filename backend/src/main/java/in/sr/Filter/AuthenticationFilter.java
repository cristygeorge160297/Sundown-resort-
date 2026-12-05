package in.sr.Filter;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebFilter("/*")
public class AuthenticationFilter extends HttpFilter implements Filter {
 
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) 
			throws IOException, ServletException {
		
		HttpServletRequest httpRequest = (HttpServletRequest) request;
		HttpServletResponse httpResponse = (HttpServletResponse) response;
		HttpSession session = httpRequest.getSession(false);

		String requestURI = httpRequest.getRequestURI();
		String contextPath = httpRequest.getContextPath();
		String path = requestURI.substring(contextPath.length());

        // Public pages
        boolean publicPage =
                path.equals("/") ||
                path.equals("/index.jsp") ||
                path.equals("/login.jsp") ||
                path.equals("/register.jsp") ||
                path.equals("/login") ||
                path.equals("/register") ||
                path.startsWith("/css/") ||
                path.startsWith("/js/") ||
                path.startsWith("/images/");

     // Allow public pages
        if (publicPage) {
			chain.doFilter(request, response);
            return;
        }
        
     // Check login
		if (session == null || session.getAttribute("role") == null) {
			httpResponse.sendRedirect(contextPath + "/login.jsp");
			return;
		}

        // Get logged-in user's role
        String role = (String) session.getAttribute("role");

        // Customer pages
        boolean customerPage = path.equals("/customerDashboard.jsp") ||
        		path.equals("/customerProfile.jsp") ||
                path.equals("/customerProfile") ||
                path.equals("/customerRooms") ||
                path.equals("/customerBookings") ||
                path.equals("/customerBookings.jsp") ||
                path.equals("/customerBookings") ||
                path.equals("/customerBookings.jsp") ||
                path.equals("/customerServiceRequest") ||
                path.equals("/customerServiceRequest.jsp") ||
                path.equals("/customerFeedback") ||
                path.equals("/customerFeedback.jsp") ||
        		path.startsWith("/customer/");

        // Admin pages
        boolean adminPage = path.equals("/adminDashboard.jsp") ||
        		path.equals("/adminDashboard") ||
        		path.equals("/adminRooms") ||
                path.equals("/adminRooms.jsp") ||
                path.equals("/adminBookings") ||
                path.equals("/adminBookings.jsp") ||
                path.equals("/adminCustomers") ||
                path.equals("/adminCustomers.jsp") ||
                path.equals("/adminBilling") ||
                path.equals("/adminBilling.jsp") ||
                path.equals("/adminServiceRequest") ||
                path.equals("/adminServiceRequest.jsp") ||
                path.equals("/adminFeedback") ||
                path.equals("/adminFeedback.jsp") ||
                path.startsWith("/admin/");

        // Customer trying to access admin page
		if (customerPage && !"CUSTOMER".equals(role)) {
			httpResponse.sendRedirect(contextPath + "/login.jsp");
			return;
		}

        // Admin trying to access customer page
		if (adminPage && !"ADMIN".equals(role)) {
			httpResponse.sendRedirect(contextPath + "/login.jsp");
			return;
		}
		
		httpResponse.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
		httpResponse.setHeader("Pragma", "no-cache");
		httpResponse.setDateHeader("Expires", 0);

		// Access allowed
		chain.doFilter(request, response);
	}
}
