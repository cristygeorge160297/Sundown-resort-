<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="in.sr.Model.Booking"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>My Bookings - Sundown Resort</title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">
	<style>
		body {
				margin: 0;
				font-family: Arial, sans-serif;
				min-height: 100vh;
				background: linear-gradient(rgba(0, 0, 0, 0.10), rgba(0, 0, 0, 0.10)),
					url('images/customerdash2.avif');
				background-size: cover;
				background-position: center;
				background-attachment: fixed;
			}
	</style>
</head>

<body class="bg-light">

<!-- Navbar -->

<nav class="navbar navbar-dark bg-dark">

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="customerDashboard.jsp">
            Sundown Resort
        </a>

        <div>

            <a href="customerDashboard.jsp"
               class="btn btn-outline-light btn-sm me-2">
                Dashboard
            </a>

            <a href="customerProfile"
               class="btn btn-outline-light btn-sm me-2">
                My Profile
            </a>

            <a href="logout"
               class="btn btn-danger btn-sm">
                Logout
            </a>

        </div>

    </div>

</nav>


<!-- Main Content -->

<div class="container mt-5">

    <div class="card shadow-sm border-0">

        <div class="card-body p-4">

            <h2 class="fw-bold mb-4">
                My Bookings
            </h2>


            <%
                List<Booking> bookings =
                    (List<Booking>) request.getAttribute("bookings");

                if (bookings == null || bookings.isEmpty()) {
            %>

                <div class="alert alert-info text-center">
                    You don't have any bookings yet.
                </div>

            <%
                } else {
            %>

                <div class="table-responsive">

                    <table class="table table-bordered table-hover align-middle">

                        <thead class="table-dark">

                            <tr>

                                <th>Booking ID</th>

                                <th>Room</th>

                                <th>Room Type</th>

                                <th>Check-In</th>

                                <th>Check-Out</th>

                                <th>Guests</th>

                                <th>Total Amount</th>

                                <th>Status</th>

                                <th>Booking Date</th>

                            </tr>

                        </thead>

                        <tbody>

                        <%
                            for (Booking booking : bookings) {
                        %>

                            <tr>

                                <td>
                                    <%= booking.getBookingId() %>
                                </td>

                                <td>
                                    <%= booking.getRoomNumber() %>
                                </td>

                                <td>
                                    <%= booking.getRoomType() %>
                                </td>

                                <td>
                                    <%= booking.getCheckInDate() %>
                                </td>

                                <td>
                                    <%= booking.getCheckOutDate() %>
                                </td>

                                <td>
                                    <%= booking.getNumberOfGuests() %>
                                </td>

                                <td>
                                    ₹<%= String.format("%.2f",
                                        booking.getTotalAmount()) %>
                                </td>

                                <td>

                                    <%
                                        String status =
                                            booking.getStatus();

                                        if ("PENDING".equalsIgnoreCase(status)) {
                                    %>

                                        <span class="badge bg-warning text-dark">
                                            PENDING
                                        </span>

                                    <%
                                        } else if ("CONFIRMED".equalsIgnoreCase(status)) {
                                    %>

                                        <span class="badge bg-success">
                                            CONFIRMED
                                        </span>

                                    <%
                                        } else if ("CANCELLED".equalsIgnoreCase(status)) {
                                    %>

                                        <span class="badge bg-danger">
                                            CANCELLED
                                        </span>

                                    <%
                                        } else if ("COMPLETED".equalsIgnoreCase(status)) {
                                    %>

                                        <span class="badge bg-primary">
                                            COMPLETED
                                        </span>

                                    <%
                                        } else {
                                    %>

                                        <span class="badge bg-secondary">
                                            <%= status %>
                                        </span>

                                    <%
                                        }
                                    %>

                                </td>

                                <td>
                                    <%= booking.getBookingDate() %>
                                </td>

                            </tr>

                        <%
                            }
                        %>

                        </tbody>

                    </table>

                </div>

            <%
                }
            %>

        </div>

    </div>

</div>


<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>

</html>