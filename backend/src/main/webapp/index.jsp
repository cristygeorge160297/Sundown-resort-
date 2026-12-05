
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>Sundown Resort</title>

    <!-- Bootstrap -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

    <style>

        body {
            font-family: Arial, sans-serif;
        }

        .hero {
            min-height: 90vh;
            background:
                linear-gradient(
                    rgba(0, 0, 0, 0.45),
                    rgba(0, 0, 0, 0.45)
                ),
                url('images/home1.avif');

            background-size: cover;
            background-position: center;

            display: flex;
            align-items: center;
        }

        .hero-content {
            color: white;
        }

        .hero-content h1 {
            font-size: 55px;
            font-weight: bold;
        }

        .hero-content p {
            font-size: 20px;
        }

        .section-title {
            font-weight: bold;
            margin-bottom: 15px;
        }

        .facility-card {
            transition: 0.3s;
        }

        .facility-card:hover {
            transform: translateY(-5px);
        }
		.facility-card {
			background: rgba(255, 255, 255, 0.15);
			backdrop-filter: blur(2px);
			-webkit-backdrop-filter: blur(2px);
			border-color: grey;
			border-size:5px;
		}
        .about-img {
            width: 100%;
            height: 350px;
            object-fit: cover;
        }

        footer {
            background-color: #212529;
            color: white;
        }
        #services{
         min-height: 50vh;
            background:
                linear-gradient(
                    rgba(0, 0, 0, 0.45),
                    rgba(0, 0, 0, 0.45)
                ),
                url('images/home3.avif');

            background-size: cover;
            background-position: center;

            display: flex;
            align-items: center;
        }
        .service-card{
        border:1px solid white ;
        border-radius:10px;
       
        }
        #facilities{
         min-height: 50vh;
            background:
                linear-gradient(
                    rgba(0, 0, 0, 0.45),
                    rgba(0, 0, 0, 0.45)
                ),
                url('images/home4.avif');

            background-size: cover;
            background-position: center;

            display: flex;
            align-items: center;
        }

    </style>

</head>

<body>


<!-- ================= NAVBAR ================= -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">

    <div class="container">

        <a class="navbar-brand fw-bold" href="index.jsp">
            Sundown Resort
        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarMenu">

            <span class="navbar-toggler-icon"></span>

        </button>


        <div class="collapse navbar-collapse"
             id="navbarMenu">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link active"
                       href="index.jsp">
                        Home
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="#about">
                        About
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="#facilities">
                        Facilities
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="#services">
                        Services
                    </a>
                </li>

                <li class="nav-item ms-lg-2">

                    <a class="btn btn-outline-light"
                       href="register.jsp">

                        Register

                    </a>

                </li>

                <li class="nav-item ms-lg-2">

                    <a class="btn btn-warning"
                       href="login.jsp">

                        Login

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>


<!-- ================= HERO ================= -->

<section class="hero">

    <div class="container">

        <div class="hero-content">
				
				<h1>Welcome to Sundown Resort</h1>

				<p class="mt-3">
                Relax. Refresh. Reconnect.
            </p>

            <p>
                Experience comfortable stays,
                exceptional hospitality and memorable moments.
            </p>

            <div class="mt-4">

                <a href="register.jsp"
                   class="btn btn-warning btn-lg me-2">

                    Book Your Stay

                </a>

                <a href="#about"
                   class="btn btn-outline-light btn-lg">

                    Explore Resort

                </a>

            </div>

        </div>

    </div>

</section>


<!-- ================= ABOUT ================= -->

<section id="about" class="py-5">

    <div class="container">

        <div class="row align-items-center g-4">

            <div class="col-md-6">

                <img src="images/home2.avif"
                     class="about-img rounded shadow"
                     alt="Sundown Resort">

            </div>


            <div class="col-md-6">

                <h2 class="section-title">
                    About Sundown Resort
                </h2>

                <p class="text-muted">

                    Sundown Resort provides a comfortable and
                    relaxing environment for guests looking
                    for a memorable stay.

                </p>

                <p class="text-muted">

                    From room reservations and resort amenities
                    to concierge services and guest support,
                    our resort management system helps provide
                    a smooth experience for every guest.

                </p>

                <a href="register.jsp"
                   class="btn btn-dark">

                    Plan Your Stay

                </a>

            </div>

        </div>

    </div>

</section>


<!-- ================= FACILITIES ================= -->

<section id="facilities"
         class="py-5 bg-light">

    <div class="container">

        <div class="text-center mb-5">

            <h2 class="section-title text-light">
                Our Facilities
            </h2>

            <p class="text-light">
                Everything you need for a comfortable stay
            </p>

        </div>


        <div class="row g-4">


            <div class="col-md-4">

                <div class="card facility-card
                            h-100 shadow-sm">

                    <div class="card-body text-center p-4">

                        <h4 class="text-light">
                            Comfortable Rooms
                        </h4>

                        <p class="text-light">

                            Well-maintained rooms designed
                            for a peaceful and comfortable stay.

                        </p>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card facility-card
                            h-100 shadow-sm">

                    <div class="card-body text-center p-4">

                        <h4 class="text-light">
                            Resort Amenities
                        </h4>

                        <p class="text-light">

                            Enjoy a variety of amenities and
                            recreational facilities during your stay.

                        </p>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card facility-card
                            h-100 shadow-sm">

                    <div class="card-body text-center p-4">

                        <h4 class="text-light">
                            Guest Support
                        </h4>

                        <p class="text-light">

                            Our service management system helps
                            guests request assistance whenever needed.

                        </p>

                    </div>

                </div>

            </div>


        </div>

    </div>

</section>


<!-- ================= SERVICES ================= -->

<section id="services"
         class="py-5 mt-3">

    <div class="container">

        <div class="text-center mb-5">

            <h2 class="section-title text-light">
                Our Services
            </h2>

            <p class="text-light">
                Designed to make your stay convenient
            </p>

        </div>


        <div class="row g-4">

            <div class="col-md-3 service-card">

                <div class="text-center text-light">

                    <h5 class="mt-3">
                        Room Booking
                    </h5>

                    <p class="text-light">
                        Check availability and reserve your room.
                    </p>

                </div>

            </div>


            <div class="col-md-3 service-card">

                <div class="text-center text-light">

                    <h5 class="mt-3">
                        Concierge
                    </h5>

                    <p class="text-light">
                        Request assistance and guest services.
                    </p>

                </div>

            </div>


            <div class="col-md-3 service-card ">

                <div class="text-center text-light">

                    <h5 class="mt-3">
                        Housekeeping
                    </h5>

                    <p class="text-light">
                        Manage housekeeping and maintenance requests.
                    </p>

                </div>

            </div>


            <div class="col-md-3 service-card">

                <div class="text-center text-light">

                    <h5 class="mt-3">
                        Guest Feedback
                    </h5>

                    <p class="text-light">
                        Share your experience with the resort.
                    </p>

                </div>

            </div>


        </div>

    </div>

</section>


<!-- ================= CTA ================= -->

<section class="py-5 bg-dark text-white">

    <div class="container text-center">

        <h2>
            Ready to plan your stay?
        </h2>

        <p class="mt-3">
            Register with Sundown Resort and start your reservation.
        </p>

        <a href="register.jsp"
           class="btn btn-warning btn-lg mt-2">

            Register Now

        </a>

    </div>

</section>


<!-- ================= FOOTER ================= -->

<footer class="py-4">

    <div class="container">

        <div class="row">

            <div class="col-md-6">

                <h5>
                    Sundown Resort
                </h5>

                <p class="text-light">
                    Your comfort, our priority.
                </p>

            </div>


            <div class="col-md-6 text-md-end">

                <p class="mb-1">
                    Email: info@sundownresort.com
                </p>

                <p class="mb-0">
                    Phone: +91 98765 43210
                </p>

            </div>

        </div>


        <hr>


        <div class="text-center">

            <small>
                © 2026 Sundown Resort. All Rights Reserved.
            </small>

        </div>

    </div>

</footer>


<!-- Bootstrap JavaScript -->

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>

</html>
