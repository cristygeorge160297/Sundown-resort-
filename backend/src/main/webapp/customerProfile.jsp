<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%
    String edit = request.getParameter("edit");
    boolean editMode = "true".equals(edit);
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <title>My Profile - Sundown Resort</title>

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

<!-- ================= NAVBAR ================= -->

<nav class="navbar navbar-expand-lg navbar-dark bg-light">

    <div class="container">

        <a class="navbar-brand fw-bold text-dark"
           href="customerDashboard.jsp">
            Sundown Resort
        </a>

        <div class="ms-auto">

            <a href="customerDashboard.jsp"
               class="btn btn-outline-dark btn-sm me-2">
                Dashboard
            </a>

            <a href="logout"
               class="btn btn-danger btn-sm">
                Logout
            </a>

        </div>

    </div>

</nav>


<!-- ================= PROFILE ================= -->

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-8 col-lg-6">

            <div class="card shadow-sm border-0">

					<div class="card-body p-4">
						<%
						if (editMode) {
						%>

						<form action="customerProfile" method="post">

							<%
							}
							%>

							<%
							String success = request.getParameter("success");

							if ("updated".equals(success)) {
							%>

							<div class="alert alert-success text-center">Profile
								updated successfully.</div>

							<%
							}

							String error = request.getParameter("error");

							if ("failed".equals(error)) {
							%>

							<div class="alert alert-danger text-center">Failed to
								update profile. Please try again.</div>

							<%
							}
							%>
							<h3 class="text-center fw-bold mb-4">My Profile</h3>


							<div class="mb-3">

								<label class="form-label fw-bold"> Customer ID </label> <input
									type="text" class="form-control" value="${customer.customerId}"
									readonly>

							</div>


							<div class="mb-3">

								<label class="form-label fw-bold"> Name </label> 
								<input type="text" class="form-control" name="customerName"
									value="${customer.customerName}"
									<%= editMode ? "" : "readonly" %>>

							</div>


							<div class="mb-3">

								<label class="form-label fw-bold"> Email </label> 
								<input type="email" class="form-control" value="${customer.email}"
									readonly>

							</div>


							<div class="mb-3">

								<label class="form-label fw-bold"> Phone </label> 
								<input type="text" class="form-control" name="phone"
									value="${customer.phone}"
									<%= editMode ? "" : "readonly" %>>

							</div>


							<div class="mb-3">

								<label class="form-label fw-bold"> Address </label>

								<textarea class="form-control" rows="3" name="address"
									<%= editMode ? "" : "readonly" %>>${customer.address}</textarea>

							</div>


							<div class="mb-4">

								<label class="form-label fw-bold"> Account Status </label> <input
									type="text" class="form-control" value="${customer.status}"
									readonly>

							</div>


							<div class="d-flex justify-content-between">

								<a href="customerDashboard.jsp" class="btn btn-secondary">
									Back </a>

								<%
							if (!editMode) {
							%>

								<a href="customerProfile?edit=true" class="btn btn-primary">
									Edit Profile </a>

								<%
							} else {
							%>

								<button type="submit" class="btn btn-success">Update
									Profile</button>

								<%
								}
								%>

							</div>
							<%
							if (editMode) {
							%>

						</form>

						<%
						}
						%>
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

</body>

</html>