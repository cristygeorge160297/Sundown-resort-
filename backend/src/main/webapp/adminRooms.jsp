<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="in.sr.Model.Room" %>

<%@ taglib prefix="c"
    uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Room Management - Sundown Resort</title>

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

	<!-- Navbar -->

	<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

		<div class="container">

			<a class="navbar-brand fw-bold" href="adminDashboard.jsp">
				Sundown Resort </a>

			<div class="ms-auto">

				<span class="text-white me-3"> Welcome,
					${sessionScope.adminName} </span> <a href="adminDashboard.jsp"
					class="btn btn-outline-light btn-sm me-2"> Dashboard </a> <a
					href="logout" class="btn btn-danger btn-sm"> Logout </a>

			</div>

		</div>

	</nav>


	<!-- Room Management -->

	<div class="container mt-5">

		<div
			class="d-flex justify-content-between
                align-items-center mb-4">

			<div>

				<h2 class="fw-bold text-light">Room Management</h2>

				<p class="text-light mb-0">Manage resort rooms and their status.
				</p>

			</div>

		</div>
		
		<%
    String success = request.getParameter("success");
    String error = request.getParameter("error");

    // Room added successfully
    if ("added".equals(success)) {
%>

    <div class="alert alert-success text-center">
        Room added successfully.
    </div>

<%
    }

    // Room updated successfully
    if ("updated".equals(success)) {
%>

    <div class="alert alert-success text-center">
        Room updated successfully.
    </div>

<%
    }

    // Room number already exists
    if ("exists".equals(error)) {
%>

    <div class="alert alert-warning text-center">
        Room number already exists. Please use a different room number.
    </div>

<%
    }

    // Add/Update failed
    if ("failed".equals(error)) {
%>

    <div class="alert alert-danger text-center">
        Room could not be added or updated. Please try again.
    </div>

<%
    }
%>

		<!-- Add Room Form -->
		<%
    Room editRoom = (Room) request.getAttribute("editRoom");

    boolean editMode = (editRoom != null);
%>

<div class="card shadow-sm border-0 mb-4">

    <div class="card-body p-4">

        <h4 class="fw-bold mb-4 text-center">

            <%= editMode ? "Edit Room" : "Add New Room" %>

        </h4>

        <form action="adminRooms" method="post">

            <!-- Action -->
            <input type="hidden"
                   name="action"
                   value="<%= editMode ? "update" : "add" %>">

            <!-- Room ID -->
            <% if (editMode) { %>

                <input type="hidden"
                       name="roomId"
                       value="<%= editRoom.getRoomId() %>">

            <% } %>


            <div class="row g-3">

                <!-- Room Number -->
                <div class="col-md-4">

                    <label class="form-label">
                        Room Number
                    </label>

                    <input type="text"
                           name="roomNumber"
                           class="form-control"
                           value="<%= editMode
                                   ? editRoom.getRoomNumber()
                                   : "" %>"
                           required>

                </div>


                <!-- Room Type -->
                <div class="col-md-4">

                    <label class="form-label">
                        Room Type
                    </label>

                    <select name="roomType"
                            class="form-select"
                            required>

                        <option value="STANDARD"
                            <%= editMode &&
                                "STANDARD".equals(editRoom.getRoomType())
                                ? "selected" : "" %>>
                            Standard
                        </option>

                        <option value="DELUXE"
                            <%= editMode &&
                                "DELUXE".equals(editRoom.getRoomType())
                                ? "selected" : "" %>>
                            Deluxe
                        </option>

                        <option value="SUITE"
                            <%= editMode &&
                                "SUITE".equals(editRoom.getRoomType())
                                ? "selected" : "" %>>
                            Suite
                        </option>

                    </select>

                </div>


                <!-- Price -->
                <div class="col-md-4">

                    <label class="form-label">
                        Price Per Night
                    </label>

                    <input type="number"
                           name="pricePerNight"
                           class="form-control"
                           step="0.01"
                           min="0"
                           value="<%= editMode
                                   ? editRoom.getPricePerNight()
                                   : "" %>"
                           required>

                </div>


                <!-- Capacity -->
                <div class="col-md-6">

                    <label class="form-label">
                        Capacity
                    </label>

                    <input type="number"
                           name="capacity"
                           class="form-control"
                           min="1"
                           value="<%= editMode
                                   ? editRoom.getCapacity()
                                   : "" %>"
                           required>

                </div>


                <!-- Status -->
                <div class="col-md-6">

                    <label class="form-label">
                        Status
                    </label>

                    <select name="status"
                            class="form-select"
                            required>

                        <option value="AVAILABLE"
                            <%= editMode &&
                                "AVAILABLE".equals(editRoom.getStatus())
                                ? "selected" : "" %>>
                            Available
                        </option>

                        <option value="MAINTENANCE"
                            <%= editMode &&
                                "MAINTENANCE".equals(editRoom.getStatus())
                                ? "selected" : "" %>>
                            Maintenance
                        </option>

                        <option value="INACTIVE"
                            <%= editMode &&
                                "INACTIVE".equals(editRoom.getStatus())
                                ? "selected" : "" %>>
                            Inactive
                        </option>

                    </select>

                </div>
			</div>

                <!-- Button -->
             <div class="row mt-3 justify-content-center">   
                <div class="col-md-4">

                    <button type="submit"
                            class="btn <%= editMode
                                ? "btn-warning"
                                : "btn-primary" %> w-100">

                        <%= editMode
                            ? "Update Room"
                            : "Add Room" %>

                    </button>

                </div>

            </div>

        </form>


        <!-- Cancel Edit -->
        <% if (editMode) { %>

            <div class="text-center mt-3">

                <a href="adminRooms"
                   class="btn btn-outline-secondary">

                    Cancel

                </a>

            </div>

        <% } %>

    </div>

</div>
		<!-- Room Table -->

		<div class="card shadow-sm border-0">

			<div class="card-body">

				<div class="table-responsive">

					<table
						class="table table-hover
                              align-middle">

						<thead class="table-dark">

							<tr>

								<th>ID</th>

								<th>Room Number</th>

								<th>Room Type</th>

								<th>Price / Night</th>

								<th>Capacity</th>

								<th>Status</th>

								<th>Action</th>

							</tr>

						</thead>

						<tbody>

							<c:forEach var="room" items="${rooms}">

								<tr>

									<td>${room.roomId}</td>

									<td>${room.roomNumber}</td>

									<td>${room.roomType}</td>

									<td>₹${room.pricePerNight}</td>

									<td>${room.capacity}</td>

									<td><c:choose>

											<c:when test="${room.status == 'AVAILABLE'}">

												<span class="badge bg-success"> AVAILABLE </span>

											</c:when>

											<c:when test="${room.status == 'MAINTENANCE'}">

												<span class="badge bg-warning text-dark"> MAINTENANCE
												</span>

											</c:when>

											<c:otherwise>

												<span class="badge bg-secondary"> ${room.status} </span>

											</c:otherwise>

										</c:choose></td>

									<td>
										<a href="adminRooms?edit=${room.roomId}"
										   class="btn btn-sm btn-warning">
										    Edit
										</a>
											
									</td>

								</tr>

							</c:forEach>

						</tbody>

					</table>

				</div>

			</div>

		</div>

	</div>


	<!-- Footer -->

	<footer
		class="bg-dark text-white
               text-center mt-5 py-3">

		<p class="mb-0">© 2026 Sundown Resort. All Rights Reserved.</p>

	</footer>

</body>

</html>