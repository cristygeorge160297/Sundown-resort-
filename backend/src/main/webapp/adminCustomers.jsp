<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="in.sr.Model.Customer"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Customer Management - Sundown Resort</title>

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

<!-- Navbar -->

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


<!-- Main Content -->

<div class="container mt-5">

    <div class="card shadow-sm border-0">

        <div class="card-body p-4">

            <h2 class="fw-bold mb-4">
                Customer Management
            </h2>


            <!-- Success Messages -->

            <%
                String success =
                    request.getParameter("success");

                if ("active".equals(success)) {
            %>

                <div class="alert alert-success">
                    Customer activated successfully.
                </div>

            <%
                } else if ("inactive".equals(success)) {
            %>

                <div class="alert alert-warning">
                    Customer deactivated successfully.
                </div>

            <%
                }

                String error =
                    request.getParameter("error");

                if ("failed".equals(error)) {
            %>

                <div class="alert alert-danger">
                    Unable to update customer status.
                </div>

            <%
                }
            %>


            <%
                List<Customer> customers =
                    (List<Customer>)
                    request.getAttribute("customers");

                if (customers == null ||
                    customers.isEmpty()) {
            %>

                <div class="alert alert-info text-center">
                    No customers found.
                </div>

            <%
                } else {
            %>


            <div class="table-responsive">

                <table
                    class="table table-bordered table-hover align-middle">

                    <thead class="table-dark">

                        <tr>

                            <th>ID</th>

                            <th>Customer Name</th>

                            <th>Email</th>

                            <th>Phone</th>

                            <th>Status</th>

                            <th>Registered Date</th>

                            <th>Action</th>

                        </tr>

                    </thead>


                    <tbody>

                    <%
                        for (Customer customer : customers) {
                    %>

                        <tr>

                            <td>
                                <%= customer.getCustomerId() %>
                            </td>

                            <td>
                                <%= customer.getCustomerName() %>
                            </td>

                            <td>
                                <%= customer.getEmail() %>
                            </td>

                            <td>
                                <%= customer.getPhone() %>
                            </td>


                            <!-- Status -->

                            <td>

                                <%
                                    if ("ACTIVE".equalsIgnoreCase(
                                            customer.getStatus())) {
                                %>

                                    <span class="badge bg-success">
                                        ACTIVE
                                    </span>

                                <%
                                    } else {
                                %>

                                    <span class="badge bg-danger">
                                        INACTIVE
                                    </span>

                                <%
                                    }
                                %>

                            </td>


                            <!-- Registered Date -->

                            <td>
                                <%= customer.getCreatedDate() %>
                            </td>


                            <!-- Actions -->

                            <td>

                                <a
                                    href="adminCustomers?customerId=<%= customer.getCustomerId() %>"
                                    class="btn btn-primary btn-sm me-1">
                                    View
                                </a>


                                <%
                                    if ("ACTIVE".equalsIgnoreCase(
                                            customer.getStatus())) {
                                %>

                                    <form
                                        action="adminCustomers"
                                        method="post"
                                        class="d-inline">

                                        <input
                                            type="hidden"
                                            name="customerId"
                                            value="<%= customer.getCustomerId() %>">

                                        <input
                                            type="hidden"
                                            name="status"
                                            value="INACTIVE">

                                        <button
                                            type="submit"
                                            class="btn btn-warning btn-sm">

                                            Deactivate

                                        </button>

                                    </form>

                                <%
                                    } else {
                                %>

                                    <form
                                        action="adminCustomers"
                                        method="post"
                                        class="d-inline">

                                        <input
                                            type="hidden"
                                            name="customerId"
                                            value="<%= customer.getCustomerId() %>">

                                        <input
                                            type="hidden"
                                            name="status"
                                            value="ACTIVE">

                                        <button
                                            type="submit"
                                            class="btn btn-success btn-sm">

                                            Activate

                                        </button>

                                    </form>

                                <%
                                    }
                                %>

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