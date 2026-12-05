<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>Admin Dashboard - Sundown Resort</title>

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">
<style>
		body {
				margin: 0;
				font-family: Arial, sans-serif;
				min-height: 100vh;
				background: linear-gradient(rgba(0, 0, 0, 0.10), rgba(0, 0, 0, 0.10)),
					url('images/admindash1.avif');
				background-size: cover;
				background-position: center;
				background-attachment: fixed;
			}
			.report{
			background: #010736;
			color:white;
			}
			
	</style>
</head>

<body class="bg-light">

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="adminDashboard.jsp">
            Sundown Resort
        </a>

        <div class="ms-auto">

            <span class="text-white me-3">
                Welcome,
                ${sessionScope.adminName}
            </span>

            <a href="logout"
               class="btn btn-danger btn-sm">
                Logout
            </a>

        </div>

    </div>

</nav>


<!-- Dashboard -->

<div class="container mt-5">

    <div class="mb-4">

        <h2 class="fw-bold text-light text-center">
            Admin Dashboard
        </h2>

        <p class="text-light text-center">
            Manage Sundown Resort operations from one place.
        </p>

    </div>


    <!-- Dashboard Cards -->

    <div class="row g-4">


        <!-- Room Management -->

        <div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-0 h-100">

                <div class="card-body p-4">

                    <h5 class="fw-bold">
                        Room Management
                    </h5>

                    <p class="text-muted">
                        Add, update and manage resort rooms
                        and their availability.
                    </p>

                    <a href="adminRooms"
                       class="btn btn-primary">
                        Manage Rooms
                    </a>

                </div>

            </div>

        </div>


        <!-- Booking Management -->

        <div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-0 h-100">

                <div class="card-body p-4">

                    <h5 class="fw-bold">
                        Booking Management
                    </h5>

                    <p class="text-muted">
                        View and manage customer room
                        reservations.
                    </p>

                    <a href="adminBookings"
                       class="btn btn-primary">
                        Manage Bookings
                    </a>

                </div>

            </div>

        </div>


        <!-- Customer Management -->

        <div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-0 h-100">

                <div class="card-body p-4">

                    <h5 class="fw-bold">
                        Customer Management
                    </h5>

                    <p class="text-muted">
                        View and manage registered resort
                        customers.
                    </p>

                    <a href="adminCustomers"
                       class="btn btn-primary">
                        Manage Customers
                    </a>

                </div>

            </div>

        </div>

			<!-- Billing and Payment Management -->
			<div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-0 h-100">

                <div class="card-body p-4">

						<h5 class="card-title fw-bold">Billing & Payment</h5>

						<p class="card-text text-muted">Generate bills and manage
							customer payments.</p>

						<a href="adminBilling" class="btn btn-primary"> Manage Billing

						</a>

					</div>

				</div>

			</div>
			<!-- Service Management -->

			<div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-0 h-100">

                <div class="card-body p-4">

                    <h5 class="fw-bold">
                        Service Management
                    </h5>

                    <p class="text-muted">
                        Manage resort services and customer
                        service requests.
                    </p>

                    <a href="adminServiceRequests"
                       class="btn btn-primary">
                        Manage Services
                    </a>

                </div>

            </div>

        </div>


        <!-- feedback -->

        <div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-0 h-100">

                <div class="card-body p-4">

                    <h5 class="fw-bold">
                        Feedback & Reviews
                    </h5>

                    <p class="text-muted">
                        Manage customer feedback and experiences.
                    </p>

                    <a href="adminFeedback"
                       class="btn btn-primary">
                        Manage Feedback
                    </a>

                </div>

            </div>

        </div>

    </div>

</div>
<!-- Reports & Analytics -->

<div class="card shadow-sm border-0 mt-4 report">

    <div class="card-body p-4">

        <h3 class="fw-bold text-center mb-4">
            Reports & Analytics
        </h3>


        <!-- Customer Statistics -->

        <h5 class="fw-bold mb-3">
            Customer Statistics
        </h5>

        <div class="row g-3 mb-4">

            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Total Customers
                        </h6>

                        <h2 class="fw-bold">
                            ${report.totalCustomers}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Active Customers
                        </h6>

                        <h2 class="fw-bold">
                            ${report.activeCustomers}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Inactive Customers
                        </h6>

                        <h2 class="fw-bold">
                            ${report.inactiveCustomers}
                        </h2>

                    </div>

                </div>

            </div>

        </div>


        <!-- Booking Statistics -->

        <h5 class="fw-bold mb-3">
            Booking Statistics
        </h5>

        <div class="row g-3 mb-4">

            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Total Bookings
                        </h6>

                        <h2 class="fw-bold">
                            ${report.totalBookings}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Confirmed
                        </h6>

                        <h2 class="fw-bold">
                            ${report.confirmedBookings}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Pending
                        </h6>

                        <h2 class="fw-bold">
                            ${report.pendingBookings}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Completed
                        </h6>

                        <h2 class="fw-bold">
                            ${report.completedBookings}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Cancelled
                        </h6>

                        <h2 class="fw-bold">
                            ${report.cancelledBookings}
                        </h2>

                    </div>

                </div>

            </div>

        </div>


        <!-- Billing Statistics -->

        <h5 class="fw-bold mb-3">
            Billing & Payment
        </h5>

        <div class="row g-3 mb-4">

            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Total Bills
                        </h6>

                        <h2 class="fw-bold">
                            ${report.totalBills}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Paid Bills
                        </h6>

                        <h2 class="fw-bold">
                            ${report.paidBills}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Pending Bills
                        </h6>

                        <h2 class="fw-bold">
                            ${report.pendingBills}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Failed Payments
                        </h6>

                        <h2 class="fw-bold">
                            ${report.failedBills}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Total Revenue
                        </h6>

                        <h2 class="fw-bold">
                            ₹ ${report.totalRevenue}
                        </h2>

                    </div>

                </div>

            </div>

        </div>


        <!-- Service Request Statistics -->

        <h5 class="fw-bold mb-3">
            Service Requests
        </h5>

        <div class="row g-3">

            <div class="col-md-3">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Total
                        </h6>

                        <h2 class="fw-bold">
                            ${report.totalRequests}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-3">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Pending
                        </h6>

                        <h2 class="fw-bold">
                            ${report.pendingRequests}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-3">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            In Progress
                        </h6>

                        <h2 class="fw-bold">
                            ${report.inProgressRequests}
                        </h2>

                    </div>

                </div>

            </div>


            <div class="col-md-3">

                <div class="card border-0 bg-light text-center">

                    <div class="card-body">

                        <h6 class="text-muted">
                            Completed
                        </h6>

                        <h2 class="fw-bold">
                            ${report.completedRequests}
                        </h2>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

<!-- Footer -->

<footer class="bg-dark text-white text-center mt-5 py-3">

    <p class="mb-0">
        © 2026 Sundown Resort. All Rights Reserved.
    </p>

</footer>

</body>

</html>