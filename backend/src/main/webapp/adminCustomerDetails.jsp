<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="in.sr.Model.Customer"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Customer Details - Sundown Resort</title>

    <meta name="viewport"
          content="width=device-width, initial-scale=1">

    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

</head>

<body class="bg-light">

<nav class="navbar navbar-dark bg-dark">

    <div class="container">

        <a class="navbar-brand fw-bold"
           href="adminDashboard.jsp">
            Sundown Resort
        </a>

        <div>

            <a href="adminCustomers"
               class="btn btn-outline-light btn-sm me-2">
                Customers
            </a>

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

    <div class="card shadow-sm border-0">

        <div class="card-body p-4">

            <h2 class="fw-bold mb-4">
                Customer Details
            </h2>

            <%
                Customer customer =
                    (Customer) request.getAttribute("customer");

                if (customer == null) {
            %>

                <div class="alert alert-danger">
                    Customer not found.
                </div>

            <%
                } else {
            %>

                <div class="row g-4">

                    <div class="col-md-6">

                        <label class="form-label fw-bold">
                            Customer ID
                        </label>

                        <input type="text"
                               class="form-control"
                               value="<%= customer.getCustomerId() %>"
                               readonly>

                    </div>


                    <div class="col-md-6">

                        <label class="form-label fw-bold">
                            Customer Name
                        </label>

                        <input type="text"
                               class="form-control"
                               value="<%= customer.getCustomerName() %>"
                               readonly>

                    </div>


                    <div class="col-md-6">

                        <label class="form-label fw-bold">
                            Email
                        </label>

                        <input type="text"
                               class="form-control"
                               value="<%= customer.getEmail() %>"
                               readonly>

                    </div>


                    <div class="col-md-6">

                        <label class="form-label fw-bold">
                            Phone
                        </label>

                        <input type="text"
                               class="form-control"
                               value="<%= customer.getPhone() %>"
                               readonly>

                    </div>


                    <div class="col-md-12">

                        <label class="form-label fw-bold">
                            Address
                        </label>

                        <textarea
                            class="form-control"
                            rows="3"
                            readonly><%= customer.getAddress() %></textarea>

                    </div>


                    <div class="col-md-6">

                        <label class="form-label fw-bold">
                            Status
                        </label>

                        <div class="mt-2">

                            <%
                                if ("ACTIVE".equalsIgnoreCase(
                                        customer.getStatus())) {
                            %>

                                <span class="badge bg-success fs-6">
                                    ACTIVE
                                </span>

                            <%
                                } else {
                            %>

                                <span class="badge bg-danger fs-6">
                                    INACTIVE
                                </span>

                            <%
                                }
                            %>

                        </div>

                    </div>


                    <div class="col-md-6">

                        <label class="form-label fw-bold">
                            Registered Date
                        </label>

                        <input type="text"
                               class="form-control"
                               value="<%= customer.getCreatedDate() %>"
                               readonly>

                    </div>

                </div>


                <div class="mt-4">

                    <a href="adminCustomers"
                       class="btn btn-secondary">
                        Back to Customers
                    </a>

                </div>

            <%
                }
            %>

        </div>

    </div>

</div>

</body>

</html>