<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="in.sr.Model.Booking" %>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Booking Management - Sundown Resort</title>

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
		url('images/admindash2.avif');
	background-size: cover;
	background-position: center;
	background-attachment: fixed;
}
</style>
</head>

<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="adminDashboard.jsp">
            Sundown Resort
        </a>

        <div>

            <a href="adminDashboard.jsp"
               class="btn btn-outline-light btn-sm me-2">
                Dashboard
            </a>

            <a href="logout"
               class="btn btn-danger btn-sm">
                Logout
            </a>

        </div>

    </div>

</nav>


<div class="container mt-5">

    <div class="text-center mb-4">

        <h2 class="fw-bold text-light">
            Booking Management
        </h2>

        <p class="text-light">
            View and manage customer room bookings.
        </p>

    </div>


    <%
        String success =
            request.getParameter("success");

        String error =
            request.getParameter("error");

        if ("confirmed".equals(success)) {
    %>

        <div class="alert alert-success text-center">
            Booking confirmed successfully.
        </div>

    <%
        } else if ("cancelled".equals(success)) {
    %>

        <div class="alert alert-success text-center">
            Booking cancelled successfully.
        </div>

    <%
        } else if ("completed".equals(success)) {
    %>

        <div class="alert alert-success text-center">
            Booking marked as completed.
        </div>

    <%
        } else if ("failed".equals(error)) {
    %>

        <div class="alert alert-danger text-center">
            Unable to update booking status.
        </div>

    <%
        }
    %>


    <%
        List<Booking> bookings =
            (List<Booking>) request.getAttribute("bookings");
    %>


    <div class="card shadow-sm border-0">

        <div class="card-body p-4">

            <div class="table-responsive">

                <table class="table table-hover
                              align-middle text-center">

                    <thead class="table-dark">

                        <tr>

                            <th>ID</th>

                            <th>Customer</th>

                            <th>Room</th>

                            <th>Check-In</th>

                            <th>Check-Out</th>

                            <th>Guests</th>

                            <th>Amount</th>

                            <th>Status</th>

                            <th>Action</th>

                        </tr>

                    </thead>


                    <tbody>

                    <%
                        if (bookings == null ||
                            bookings.isEmpty()) {
                    %>

                        <tr>

                            <td colspan="9"
                                class="text-muted">

                                No bookings found.

                            </td>

                        </tr>

                    <%
                        } else {

                            for (Booking booking : bookings) {
                    %>

                        <tr>

                            <td>
                                <%= booking.getBookingId() %>
                            </td>

                            <td>

                                <strong>
                                    <%= booking.getCustomerName() %>
                                </strong>

                                <br>

                                <small class="text-muted">
                                    <%= booking.getCustomerEmail() %>
                                </small>

                            </td>

                            <td>

                                <strong>
                                    <%= booking.getRoomNumber() %>
                                </strong>

                                <br>

                                <small class="text-muted">
                                    <%= booking.getRoomType() %>
                                </small>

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
                                ₹ <%= booking.getTotalAmount() %>
                            </td>

                            <td>

                                <span class="badge
                                    <%= "PENDING".equals(booking.getStatus())
                                        ? "bg-warning text-dark"
                                        : "CONFIRMED".equals(booking.getStatus())
                                            ? "bg-success"
                                            : "CANCELLED".equals(booking.getStatus())
                                                ? "bg-danger"
                                                : "bg-primary" %>">

                                    <%= booking.getStatus() %>

                                </span>

                            </td>


                            <td>

                                <% if ("PENDING".equals(booking.getStatus())) { %>

                                    <form action="adminBookings"
                                          method="post"
                                          class="d-inline">

                                        <input type="hidden"
                                               name="bookingId"
                                               value="<%= booking.getBookingId() %>">

                                        <input type="hidden"
                                               name="status"
                                               value="CONFIRMED">

                                        <button type="submit"
                                                class="btn btn-success btn-sm">
                                            Confirm
                                        </button>

                                    </form>


                                    <form action="adminBookings"
                                          method="post"
                                          class="d-inline">

                                        <input type="hidden"
                                               name="bookingId"
                                               value="<%= booking.getBookingId() %>">

                                        <input type="hidden"
                                               name="status"
                                               value="CANCELLED">

                                        <button type="submit"
                                                class="btn btn-danger btn-sm">
                                            Cancel
                                        </button>

                                    </form>

                                <% } else if ("CONFIRMED".equals(booking.getStatus())) { %>

                                    <form action="adminBookings"
                                          method="post"
                                          class="d-inline">

                                        <input type="hidden"
                                               name="bookingId"
                                               value="<%= booking.getBookingId() %>">

                                        <input type="hidden"
                                               name="status"
                                               value="CANCELLED">

                                        <button type="submit"
                                                class="btn btn-danger btn-sm">
                                            Cancel
                                        </button>

                                    </form>


                                    <form action="adminBookings"
                                          method="post"
                                          class="d-inline">

                                        <input type="hidden"
                                               name="bookingId"
                                               value="<%= booking.getBookingId() %>">

                                        <input type="hidden"
                                               name="status"
                                               value="COMPLETED">

                                        <button type="submit"
                                                class="btn btn-primary btn-sm">
                                            Complete
                                        </button>

                                    </form>

                                <% } else { %>

                                    <span class="text-muted">
                                        No action
                                    </span>

                                <% } %>

                            </td>

                        </tr>

                    <%
                            }
                        }
                    %>

                    </tbody>

                </table>

            </div>

        </div>

    </div>

</div>

</body>

</html>