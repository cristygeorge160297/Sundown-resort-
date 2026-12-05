<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="in.sr.Model.Room" %>

<!DOCTYPE html>

<html>

<head>

    <meta charset="UTF-8">

    <title>Room Booking - Sundown Resort</title>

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

            <a href="logout"
               class="btn btn-danger btn-sm">

                Logout

            </a>

        </div>

    </div>

</nav>

<%
    String success =
        request.getParameter("success");

    String urlError =
        request.getParameter("error");

    String requestError =
        (String) request.getAttribute("error");
%>

<%
    if ("booked".equals(success)) {
%>

    <div class="alert alert-success text-center">
        Room booked successfully!
    </div>

<%
    } else if ("dates".equals(urlError)) {
%>

    <div class="alert alert-danger text-center">
        Please select valid check-in and check-out dates.
    </div>

<%
    } else if ("guests".equals(urlError)) {
%>

    <div class="alert alert-warning text-center">
        Maximum guests allowed is 4 per room.
    </div>

<%
    } else if ("unavailable".equals(urlError)) {
%>

    <div class="alert alert-warning text-center">
        This room is currently unavailable.
    </div>

<%
    } else if ("booked".equals(urlError)) {
%>

    <div class="alert alert-warning text-center">
        This room has already been booked for the selected dates.
    </div>

<%
    } else if ("failed".equals(urlError)) {
%>

    <div class="alert alert-danger text-center">
        Booking failed. Please try again.
    </div>

<%
    } else if (requestError != null) {
%>

    <div class="alert alert-danger text-center">
        <%= requestError %>
    </div>

<%
    }
%>
<div class="container mt-5">

    <!-- Page Heading -->

    <div class="text-center mb-4">

        <h2 class="fw-bold text-light">
            Room Availability
        </h2>

        <p class="text-light">
            Search for rooms based on your stay dates
            and number of guests.
        </p>

    </div>


    <!-- Search Form -->

    <div class="card shadow-sm border-0 mb-4">

        <div class="card-body p-4">

            <form action="customerRooms"
                  method="get">

                <div class="row g-3">

                    <!-- Check In -->

                    <div class="col-md-4">

                        <label class="form-label">
                            Check-In Date
                        </label>

                        <input type="date"
                               name="checkInDate"
                               class="form-control"
                               value="<%= request.getAttribute("checkInDate") != null
                                      ? request.getAttribute("checkInDate")
                                      : "" %>"
                               required>

                    </div>


                    <!-- Check Out -->

                    <div class="col-md-4">

                        <label class="form-label">
                            Check-Out Date
                        </label>

                        <input type="date"
                               name="checkOutDate"
                               class="form-control"
                               value="<%= request.getAttribute("checkOutDate") != null
                                      ? request.getAttribute("checkOutDate")
                                      : "" %>"
                               required>

                    </div>


                    <!-- Guests -->

                    <div class="col-md-4">

                        <label class="form-label">
                            Number of Guests
                        </label>

                        <input type="number"
                               name="numberOfGuests"
                               class="form-control"
                               min="1"
                               value="<%= request.getAttribute("numberOfGuests") != null
                                      ? request.getAttribute("numberOfGuests")
                                      : "" %>"
                               required>

                    </div>


                    <!-- Search Button -->

                    <div class="col-12 text-center mt-4">

                        <button type="submit"
                                class="btn btn-primary px-5">

                            Search Available Rooms

                        </button>

                    </div>

                </div>

            </form>

        </div>

    </div>


    <!-- Error -->

    <%
        String error =
            (String) request.getAttribute("error");

        if (error != null) {
    %>

        <div class="alert alert-danger text-center">

            <%= error %>

        </div>

    <%
        }
    %>


    <!-- Available Rooms -->

    <%
        List<Room> rooms =
            (List<Room>) request.getAttribute("rooms");

        if (rooms != null) {
    %>

        <div class="card shadow-sm border-0">

            <div class="card-body p-4">

                <h4 class="fw-bold mb-4">
                    Available Rooms
                </h4>


				<%
				Integer numberOfGuests = (Integer) request.getAttribute("numberOfGuests");

				if (numberOfGuests != null && numberOfGuests > 4) {
				%>

				<div class="alert alert-warning text-center">Maximum guests
					allowed is 4 per room.</div>

				<%
				} else if (rooms.isEmpty()) {
				%>

				<div class="alert alert-warning text-center">No rooms are
					available for the selected dates.</div>

				<%
				} else {
				%>
				<div class="table-responsive">

                        <table class="table table-hover
                                      align-middle text-center">

                            <thead class="table-dark">

                                <tr>

                                    <th>Room</th>

                                    <th>Room Type</th>

                                    <th>Price / Night</th>

                                    <th>Capacity</th>

                                    <th>Action</th>

                                </tr>

                            </thead>

                            <tbody>

                            <%
                                for (Room room : rooms) {
                            %>

                                <tr>

                                    <td>
                                        <%= room.getRoomNumber() %>
                                    </td>

                                    <td>
                                        <%= room.getRoomType() %>
                                    </td>

                                    <td>
                                        ₹ <%= room.getPricePerNight() %>
                                    </td>

                                    <td>
                                        <%= room.getCapacity() %>
                                    </td>

                                    <td>

									<form action="customerRooms" method="post">

										<input type="hidden" name="roomId"
											value="<%=room.getRoomId()%>"> 
											
										<input type="hidden" name="checkInDate"
											value="<%=request.getAttribute("checkInDate")%>"> 
											
										<input
											type="hidden" name="checkOutDate"
											value="<%=request.getAttribute("checkOutDate")%>">

										<input type="hidden" name="numberOfGuests"
											value="<%=request.getAttribute("numberOfGuests")%>">

										<button type="submit" class="btn btn-primary btn-sm">
											Book Room
										</button>

									</form>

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

    <%
        }
    %>

</div>

</body>

</html>