<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Feedback & Reviews</title>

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

    <div class="card shadow-sm border-0">

        <div class="card-body p-4">


            <!-- Heading -->

            <h2 class="fw-bold text-center mb-4">
                Customer Feedback & Reviews
            </h2>


            <!-- Feedback Table -->

            <div class="table-responsive">

                <table class="table table-bordered table-hover align-middle">

                    <thead class="table-dark">

                        <tr>

                            <th>Feedback ID</th>

                            <th>Customer</th>

                            <th>Rating</th>

                            <th>Comments</th>

                            <th>Date</th>

                        </tr>

                    </thead>


                    <tbody>

                        <c:forEach var="feedback"
                                   items="${feedbackList}">

                            <tr>

                                <!-- Feedback ID -->

                                <td>
                                    ${feedback.feedbackId}
                                </td>


                                <!-- Customer -->

                                <td>
                                    ${feedback.customerName}
                                </td>


                                <!-- Rating -->

                                <td>

                                    <c:choose>

                                        <c:when test="${feedback.rating == 5}">

                                            <span class="badge bg-success">
                                                5 / 5
                                            </span>

                                        </c:when>


                                        <c:when test="${feedback.rating >= 3}">

                                            <span class="badge bg-warning text-dark">
                                                ${feedback.rating} / 5
                                            </span>

                                        </c:when>


                                        <c:otherwise>

                                            <span class="badge bg-danger">
                                                ${feedback.rating} / 5
                                            </span>

                                        </c:otherwise>

                                    </c:choose>

                                </td>


                                <!-- Comments -->

                                <td>
                                    ${feedback.comments}
                                </td>


                                <!-- Date -->

                                <td>
                                    ${feedback.feedbackDate}
                                </td>

                            </tr>

                        </c:forEach>


                        <!-- No Feedback -->

                        <c:if test="${empty feedbackList}">

                            <tr>

                                <td colspan="5"
                                    class="text-center text-muted">

                                    No customer feedback found.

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