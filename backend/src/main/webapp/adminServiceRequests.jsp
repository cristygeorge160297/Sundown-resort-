<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Service Request Management</title>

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

<div class="container mt-5">

    <!-- Heading -->
    <div class="card shadow-sm border-0">

        <div class="card-body p-4">

            <h2 class="fw-bold text-center mb-4">
                Service Request Management
            </h2>


            <!-- Success Message -->
            <c:if test="${param.success == 'updated'}">

                <div class="alert alert-success">
                    Service request status updated successfully.
                </div>

            </c:if>


            <!-- Error Message -->
            <c:if test="${param.error == 'failed'}">

                <div class="alert alert-danger">
                    Failed to update service request.
                </div>

            </c:if>


            <!-- Service Request Table -->

            <div class="table-responsive">

                <table class="table table-bordered table-hover align-middle">

                    <thead class="table-dark">

                        <tr>

                            <th>Request ID</th>

                            <th>Customer</th>

                            <th>Email</th>

                            <th>Service</th>

                            <th>Description</th>

                            <th>Status</th>

                            <th>Request Date</th>

                            <th>Completed Date</th>

                            <th>Action</th>

                        </tr>

                    </thead>


                    <tbody>

                        <c:forEach var="request"
                                   items="${requests}">

                            <tr>

                                <!-- Request ID -->
                                <td>
                                    ${request.requestId}
                                </td>


                                <!-- Customer -->
                                <td>
                                    ${request.customerName}
                                </td>


                                <!-- Email -->
                                <td>
                                    ${request.customerEmail}
                                </td>


                                <!-- Service -->
                                <td>
                                    ${request.serviceType}
                                </td>


                                <!-- Description -->
                                <td>
                                    ${request.description}
                                </td>


                                <!-- Status -->
                                <td>

                                    <c:choose>

                                        <c:when test="${request.status == 'COMPLETED'}">

                                            <span class="badge bg-success">
                                                COMPLETED
                                            </span>

                                        </c:when>


                                        <c:when test="${request.status == 'IN_PROGRESS'}">

                                            <span class="badge bg-primary">
                                                IN PROGRESS
                                            </span>

                                        </c:when>


                                        <c:when test="${request.status == 'CANCELLED'}">

                                            <span class="badge bg-danger">
                                                CANCELLED
                                            </span>

                                        </c:when>


                                        <c:otherwise>

                                            <span class="badge bg-warning text-dark">
                                                PENDING
                                            </span>

                                        </c:otherwise>

                                    </c:choose>

                                </td>


                                <!-- Request Date -->
                                <td>
                                    ${request.requestDate}
                                </td>


                                <!-- Completed Date -->
                                <td>

                                    <c:choose>

                                        <c:when test="${request.completedDate != null}">
                                            ${request.completedDate}
                                        </c:when>

                                        <c:otherwise>
                                            -
                                        </c:otherwise>

                                    </c:choose>

                                </td>


                                <!-- Action -->
                                <td>

                                    <form
                                        action="adminServiceRequests"
                                        method="post">

                                        <input
                                            type="hidden"
                                            name="requestId"
                                            value="${request.requestId}">


                                        <select
                                            name="status"
                                            class="form-select form-select-sm mb-2">

                                            <option value="PENDING"
                                                ${request.status == 'PENDING' ? 'selected' : ''}>
                                                PENDING
                                            </option>

                                            <option value="IN_PROGRESS"
                                                ${request.status == 'IN_PROGRESS' ? 'selected' : ''}>
                                                IN PROGRESS
                                            </option>

                                            <option value="COMPLETED"
                                                ${request.status == 'COMPLETED' ? 'selected' : ''}>
                                                COMPLETED
                                            </option>

                                            <option value="CANCELLED"
                                                ${request.status == 'CANCELLED' ? 'selected' : ''}>
                                                CANCELLED
                                            </option>

                                        </select>


                                        <button
                                            type="submit"
                                            class="btn btn-primary btn-sm w-100">

                                            Update

                                        </button>

                                    </form>

                                </td>

                            </tr>

                        </c:forEach>


                        <!-- No Requests -->
                        <c:if test="${empty requests}">

                            <tr>

                                <td colspan="9"
                                    class="text-center text-muted">

                                    No service requests found.

                                </td>

                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>


            <!-- Back Button -->

            <div class="text-center mt-4">

                <a href="adminDashboard.jsp"
                   class="btn btn-secondary">

                    Back to Dashboard

                </a>

            </div>

        </div>

    </div>

</div>

</body>
</html>