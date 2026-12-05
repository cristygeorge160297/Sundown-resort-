<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Service Requests</title>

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

<body>

<div class="container mt-4">

    <!-- Page Heading -->

    <div class="card shadow-sm border-0 mb-4">

        <div class="card-body p-4">

            <h2 class="fw-bold">
                Service Requests
            </h2>

            <p class="text-muted mb-0">
                Request resort services and track your requests.
            </p>

        </div>

    </div>


    <!-- Messages -->

    <c:if test="${param.success == 'created'}">

        <div class="alert alert-success">
            Service request submitted successfully.
        </div>

    </c:if>


    <c:if test="${param.error == 'failed'}">

        <div class="alert alert-danger">
            Failed to submit service request.
        </div>

    </c:if>


    <!-- Create Request -->

    <div class="card shadow-sm border-0 mb-4">

        <div class="card-body p-4">

            <h5 class="fw-bold mb-3">
                Request a Service
            </h5>


            <form action="customerServiceRequest"
                  method="post">

                <div class="mb-3">

                    <label class="form-label">
                        Service Type
                    </label>

                    <select name="serviceType"
                            class="form-select"
                            required>

                        <option value="">
                            Select Service
                        </option>

                        <option value="ROOM_SERVICE">
                            Room Service
                        </option>

                        <option value="HOUSEKEEPING">
                            Housekeeping
                        </option>

                        <option value="LAUNDRY">
                            Laundry
                        </option>

                        <option value="MAINTENANCE">
                            Maintenance
                        </option>

                        <option value="FOOD_AND_BEVERAGE">
                            Food & Beverage
                        </option>

                        <option value="OTHER">
                            Other
                        </option>

                    </select>

                </div>


                <div class="mb-3">

                    <label class="form-label">
                        Description
                    </label>

                    <textarea name="description"
                              class="form-control"
                              rows="3"
                              maxlength="255"
                              placeholder="Describe your request"
                              required></textarea>

                </div>


                <button type="submit"
                        class="btn btn-primary">

                    Submit Request

                </button>

            </form>

        </div>

    </div>


    <!-- My Requests -->

    <div class="card shadow-sm border-0">

        <div class="card-body p-4">

            <h5 class="fw-bold mb-3">
                My Service Requests
            </h5>


            <div class="table-responsive">

                <table class="table table-bordered table-hover align-middle">

                    <thead class="table-dark">

                        <tr>

                            <th>Request ID</th>

                            <th>Service</th>

                            <th>Description</th>

                            <th>Status</th>

                            <th>Request Date</th>

                            <th>Completed Date</th>

                        </tr>

                    </thead>


                    <tbody>

                        <c:forEach var="request"
                                   items="${requests}">

                            <tr>

                                <td>
                                    ${request.requestId}
                                </td>

                                <td>
                                    ${request.serviceType}
                                </td>

                                <td>
                                    ${request.description}
                                </td>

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

                                <td>
                                    ${request.requestDate}
                                </td>

                                <td>

                                    <c:choose>

                                        <c:when test="${not empty request.completedDate}">
                                            ${request.completedDate}
                                        </c:when>

                                        <c:otherwise>
                                            -
                                        </c:otherwise>

                                    </c:choose>

                                </td>

                            </tr>

                        </c:forEach>


                        <c:if test="${empty requests}">

                            <tr>

                                <td colspan="6"
                                    class="text-center text-muted py-4">

                                    No service requests found.

                                </td>

                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>

        </div>

    </div>


    <div class="mt-3 mb-4">

        <a href="customerDashboard.jsp"
           class="btn btn-secondary">

            Back to Dashboard

        </a>

    </div>

</div>


<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>