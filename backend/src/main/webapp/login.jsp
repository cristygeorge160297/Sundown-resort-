
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>Sundown Resort - Login</title>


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
                url('images/login1.avif');

            background-size: cover;

            background-position: center;

            background-attachment: fixed;

        }


        /* Navbar */

        .navbar-brand {

            font-size: 24px;

            letter-spacing: 1px;

        }


        /* Login Section */

        .login-section {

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


        /* Login Card */

        .login-card {

            background: rgba(255, 255, 255, 0.96);

            border-radius: 15px;

            border: none;

            box-shadow: 0 10px 35px rgba(0, 0, 0, 0.35);

        }


        .login-card .card-body {

            padding: 40px;

        }


        .form-control {

            border-radius: 8px;

            padding: 12px 14px;

        }


        .form-control:focus {

            border-color: #ffc107;

            box-shadow:
                0 0 0 0.2rem
                rgba(255, 193, 7, 0.20);

        }


        .login-btn {

            background-color: #212529;

            border: none;

            padding: 12px;

            border-radius: 8px;

            font-weight: bold;

        }


        .login-btn:hover {

            background-color: #ffc107;

            color: #212529;

        }


        .register-link {

            color: #212529;

            font-weight: 600;

            text-decoration: none;

        }


        .register-link:hover {

            color: #d39e00;

        }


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
                       href="register.jsp">

                        Register

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>


<!-- ================= LOGIN SECTION ================= -->

<section class="login-section">

    <div class="container">

        <div class="row align-items-center g-5">


            <!-- LEFT SIDE -->

            <div class="col-lg-6">

                <div class="welcome-content">

                    <h1>

                        Welcome
                        <br>
                        Back to Sundown

                    </h1>


                    <div class="welcome-line"></div>


                    <p>

                        Sign in to manage your reservations,
                        access resort services and enjoy a
                        seamless guest experience.

                    </p>


                    <div class="mt-4">

                        <span class="me-4">
                            🏨 Your Stay
                        </span>

                        <span>
                            ✨ Your Experience
                        </span>

                    </div>

                </div>

            </div>


            <!-- RIGHT SIDE -->

            <div class="col-lg-6">


                <div class="card login-card">


                    <div class="card-body">


                        <div class="text-center mb-4">

                            <h2 class="fw-bold">
                                Guest Login
                            </h2>

                            <p class="text-muted mb-0">
                                Sign in to your account
                            </p>

                        </div>


                        <!-- LOGIN ERROR -->

                        <%
                            String error =
                                request.getParameter("error");

                            if ("invalid".equals(error)) {
                        %>

                            <div class="alert alert-danger">

                                Invalid email or password.

                            </div>

                        <%
                            } else if ("inactive".equals(error)) {
                        %>

                            <div class="alert alert-warning">

                                Your account is inactive.
                                Please contact the resort.

                            </div>

                        <%
                            }
                        %>


                        <!-- LOGIN FORM -->

                        <form action="login"
                              method="post">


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


                            <!-- PASSWORD -->

								<div class="mb-4">

									<label class="form-label fw-semibold"> Password </label> <input
										type="password" name="password" class="form-control"
										placeholder="Enter your password" required>

								</div>
								<div class="mb-3">
									<label class="form-label">Login As</label> <select name="role"
										class="form-select" required>

										<option value="">-- Select Role --</option>

										<option value="CUSTOMER">Customer</option>

										<option value="ADMIN">Admin</option>

									</select>
								</div>



								<!-- LOGIN BUTTON -->

                            <div class="d-grid">

                                <button type="submit"
                                        class="btn login-btn btn-secondary">

                                    Login

                                </button>

                            </div>


                        </form>


                        <!-- REGISTER -->

                        <div class="text-center mt-4">

                            <span class="text-muted">

                                Don't have an account?

                            </span>

                            <a href="register.jsp"
                               class="register-link">

                                Create an account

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
