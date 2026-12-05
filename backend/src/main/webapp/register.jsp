
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>Sundown Resort - Registration</title>

    <!-- Bootstrap -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">


    <style>

        body {

            margin: 0;

            font-family: Arial, sans-serif;

            min-height: 100vh;

            background:
                linear-gradient(
                    rgba(0, 0, 0, 0.55),
                    rgba(0, 0, 0, 0.55)
                ),
                url('images/register1.avif');

            background-size: cover;

            background-position: center;

            background-attachment: fixed;

        }


        /* Navbar */

        .navbar-brand {

            font-size: 24px;

            letter-spacing: 1px;

        }


        /* Registration Section */

        .register-section {

            min-height: calc(100vh - 72px);

            display: flex;

            align-items: center;

            padding: 40px 0;

        }


        /* Left Content */

        .welcome-content {

            color: white;

            padding: 30px;

        }


        .welcome-content h1 {

            font-size: 48px;

            font-weight: bold;

        }


        .welcome-content p {

            font-size: 18px;

            line-height: 1.7;

        }


        .welcome-line {

            width: 80px;

            height: 4px;

            background-color: #ffc107;

            margin: 20px 0;

        }


        /* Registration Card */

        .register-card {

            background: rgba(255, 255, 255, 0.96);

            border-radius: 15px;

            border: none;

            box-shadow: 0 10px 35px rgba(0, 0, 0, 0.35);

        }


        .register-card .card-body {

            padding: 35px;

        }


        .form-control {

            border-radius: 8px;

            padding: 11px 14px;

        }


        .form-control:focus {

            border-color: #ffc107;

            box-shadow: 0 0 0 0.2rem rgba(255, 193, 7, 0.20);

        }


        .register-btn {


            border: none;

            padding: 12px;

            border-radius: 8px;

            font-weight: bold;

        }


        .register-btn:hover {

            background-color: #ffc107;

            color: #212529;

        }


        .login-link {

            color: #212529;

            font-weight: 600;

            text-decoration: none;

        }


        .login-link:hover {

            color: #d39e00;

        }


        /* Footer */

        .footer {

            color: rgba(255, 255, 255, 0.8);

            font-size: 13px;

        }


        @media (max-width: 768px) {

            .welcome-content {

                text-align: center;

                padding-bottom: 10px;

            }

            .welcome-content h1 {

                font-size: 36px;

            }

            .welcome-line {

                margin: 20px auto;

            }

        }

    </style>

</head>


<body>


<!-- ================= NAVBAR ================= -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="index.jsp">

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

                    <a class="nav-link"
                       href="index.jsp">

                        Home

                    </a>

                </li>


                <li class="nav-item ms-lg-2">

                    <a class="btn btn-outline-light"
                       href="login.jsp">

                        Login

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>


<!-- ================= REGISTRATION ================= -->

<section class="register-section">

    <div class="container">

        <div class="row align-items-center g-5">


            <!-- LEFT SIDE -->

            <div class="col-lg-6">

                <div class="welcome-content">
                    
                    <h1>
                        Begin Your
                        <br>
                        Resort Experience
                    </h1>


                    <div class="welcome-line"></div>


                    <p>

                        Create your Sundown Resort account
                        and enjoy a seamless way to manage
                        your stay, reservations and resort
                        services.

                    </p>


                    <div class="mt-4">

                        <span class="me-4">
                            🏨 Comfortable Stays
                        </span>

                        <span>
                            ✨ Exceptional Service
                        </span>

                    </div>

                </div>

            </div>


            <!-- RIGHT SIDE -->

            <div class="col-lg-6">


                <div class="card register-card">


                    <div class="card-body">


                        <div class="text-center mb-4">

                            <h2 class="fw-bold">
                                Create Account
                            </h2>

                            <p class="text-muted mb-0">
                                Register as a guest
                            </p>

                        </div>


                        <!-- ERROR MESSAGE -->

                        <%
                            String error =
                                request.getParameter("error");

                            if ("email".equals(error)) {
                        %>

                            <div class="alert alert-warning">

                                Email already exists.
                                Please use another email.

                            </div>

                        <%
                            } else if ("failed".equals(error)) {
                        %>

                            <div class="alert alert-danger">

                                Registration failed.
                                Please try again.

                            </div>

                        <%
                            }
                        %>


                        <!-- REGISTRATION FORM -->

                        <form action="register"
                              method="post">


                            <!-- NAME -->

                            <div class="mb-3">

                                <label class="form-label fw-semibold">

                                    Customer Name

                                </label>

                                <input type="text"
                                       name="customerName"
                                       class="form-control"
                                       placeholder="Enter your full name"
                                       required>

                            </div>


                            <!-- EMAIL -->

                            <div class="mb-3">

                                <label class="form-label fw-semibold">

                                    Email Address

                                </label>

                                <input type="email"
                                       name="email"
                                       class="form-control"
                                       placeholder="Enter your email"
                                       required>

                            </div>


                            <!-- PHONE -->

                            <div class="mb-3">

                                <label class="form-label fw-semibold">

                                    Phone Number

                                </label>

                                <input type="tel"
                                       name="phone"
                                       class="form-control"
                                       placeholder="Enter your phone number"
                                       required>

                            </div>


                            <!-- PASSWORD -->

                            <div class="mb-3">

                                <label class="form-label fw-semibold">

                                    Password

                                </label>

                                <input type="password"
                                       name="password"
                                       class="form-control"
                                       placeholder="Create a password"
                                       required>

                            </div>


                            <!-- ADDRESS -->

                            <div class="mb-4">

                                <label class="form-label fw-semibold">

                                    Address

                                </label>

                                <textarea name="address"
                                          class="form-control"
                                          rows="3"
                                          placeholder="Enter your address"></textarea>

                            </div>


                            <!-- BUTTON -->

                            <div class="d-grid">

                                <button type="submit"
                                        class="btn register-btn btn-secondary">

                                    Create Account

                                </button>

                            </div>


                        </form>


                        <!-- LOGIN -->

                        <div class="text-center mt-4">

                            <span class="text-muted">
                                Already have an account?
                            </span>

                            <a href="login.jsp"
                               class="login-link">

                                Login here

                            </a>

                        </div>


                    </div>

                </div>


            </div>

        </div>


        <!-- FOOTER -->

        <div class="text-center footer mt-4">

            © 2026 Sundown Resort · All Rights Reserved

        </div>


    </div>

</section>


<!-- Bootstrap JS -->

<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>


</body>

</html>

