<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>Customer Dashboard - Sundown Resort</title>

    <!-- Bootstrap -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">
	<style>
	
		body {
			margin: 0;
			font-family: Arial, sans-serif;
			min-height: 100vh;
			background: linear-gradient(rgba(0, 0, 0, 0.10), rgba(0, 0, 0, 0.10)),
				url('images/customerdash1.avif');
			background-size: cover;
			background-position: center;
			background-attachment: fixed;
		}
		
		.transparent-card {
			background: rgba(255, 255, 255, 0.15);
			backdrop-filter: blur(2px);
			-webkit-backdrop-filter: blur(2px);
			border-color: grey;
		}
		
		.transparent-card h2 {
			color: orange;
		}
		
		.transparent-card p {
			color: white;
		}
	</style>

</head>

<body >

<!-- ================= NAVBAR ================= -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="customerDashboard.jsp">
            Sundown Resort
        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#customerNavbar">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse"
             id="customerNavbar">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link active"
                       href="customerDashboard.jsp">
                        Dashboard
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="customerProfile">
                        My Profile
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="customerBookings">
                        My Bookings
                    </a>
                </li>

                <li class="nav-item ms-lg-2">

                    <a href="logout"
                       class="btn btn-danger btn-sm mt-1">
                        Logout
                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>


<!-- ================= WELCOME SECTION ================= -->

<div class="container mt-5">

    <div class="card shadow-sm border-0 transparent-card">

        <div class="card-body p-4">

            <h2 class="fw-bold ">
                Welcome,
                ${sessionScope.customerName}!
            </h2>

            <p class=" mb-0 ">
                Welcome to your Sundown Resort customer dashboard.
                Manage your bookings, profile and resort services
                from one place.
            </p>

        </div>

    </div>


    <!-- ================= DASHBOARD CARDS ================= -->

    <div class="row g-4 mt-3">


        <!-- MY PROFILE -->

        <div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-3 h-100 ">

                <div class="card-body text-center p-4">

                    <h4 class="fw-bold">
                        My Profile
                    </h4>

                    <p class="text-muted">
                        View and update your personal information.
                    </p>

                    <a href="customerProfile"
                       class="btn btn-outline-primary">
                        View Profile
                    </a>

                </div>

            </div>

        </div>


        <!-- ROOM BOOKING -->

        <div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-3 h-100 ">

                <div class="card-body text-center p-4">

                    <h4 class="fw-bold">
                        Room Booking
                    </h4>

                    <p class="text-muted">
                        Check room availability and make a booking.
                    </p>

                    <a href="customerRooms"
                       class="btn btn-outline-success">
                        Book a Room
                    </a>

                </div>

            </div>

        </div>


        <!-- MY BOOKINGS -->

        <div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-3 h-100 ">

                <div class="card-body text-center p-4">

                    <h4 class="fw-bold">
                        My Bookings
                    </h4>

                    <p class="text-muted">
                        View your current and previous reservations.
                    </p>

                    <a href="customerBookings"
                       class="btn btn-outline-info">
                        View Bookings
                    </a>

                </div>

            </div>

        </div>


        <!-- SERVICE REQUEST -->

        <div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-3 h-100 ">

                <div class="card-body text-center p-4">

                    <h4 class="fw-bold">
                        Service Requests
                    </h4>

                    <p class="text-muted">
                        Request room service and other resort services.
                    </p>

                    <a href="customerServiceRequest"
                       class="btn btn-outline-warning">
                        Request Service
                    </a>

                </div>

            </div>

        </div>


        <!-- BILLING -->

        <div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-3 h-100 ">

                <div class="card-body text-center p-4">

                    <h4 class="fw-bold">
                        Billing & Payments
                    </h4>

                    <p class="text-muted">
                        View your bills and payment information.
                    </p>

                    <a href="customerBilling"
                       class="btn btn-outline-secondary">
                        View Billing
                    </a>

                </div>

            </div>

        </div>


        <!-- FEEDBACK -->

        <div class="col-md-6 col-lg-4">

            <div class="card shadow-sm border-3 h-100 ">

                <div class="card-body text-center p-4">

                    <h4 class="fw-bold">
                        Feedback & Reviews
                    </h4>

                    <p class="text-muted">
                        Share your experience with Sundown Resort.
                    </p>

                    <a href="customerFeedback"
                       class="btn btn-outline-dark">
                        Give Feedback
                    </a>

                </div>

            </div>

        </div>

    </div>

</div>


<!-- ================= FOOTER ================= -->

<footer class="bg-dark text-white text-center mt-5 py-3">

    <p class="mb-0">
        © 2026 Sundown Resort. All Rights Reserved.
    </p>

</footer>


<!-- Bootstrap JS -->

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>

</html>