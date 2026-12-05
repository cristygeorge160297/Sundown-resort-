<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>My Bills</title>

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

<div class="container-fluid mt-4">

    <div class="card shadow-sm border-0">

        <div class="card-body p-4">

            <h2 class="fw-bold mb-4">
                My Bills
            </h2>

            <p class="text-muted">
                View your resort bills and payment details.
            </p>


            <div class="table-responsive">

                <table class="table table-bordered table-hover align-middle">

                    <thead class="table-dark">

                        <tr>

                            <th>Bill ID</th>

                            <th>Booking ID</th>

                            <th>Room</th>

                            <th>Stay</th>

                            <th>Amount</th>

                            <th>Payment Status</th>

                            <th>Payment Method</th>

                            <th>Payment Date</th>

                        </tr>

                    </thead>


                    <tbody>

                        <c:forEach var="bill" items="${bills}">

                            <tr>

                                <td>
                                    ${bill.billId}
                                </td>

                                <td>
                                    ${bill.bookingId}
                                </td>

                                <td>

                                    <strong>
                                        ${bill.roomNumber}
                                    </strong>

                                    <br>

                                    <small class="text-muted">
                                        ${bill.roomType}
                                    </small>

                                </td>

                                <td>

                                    ${bill.checkInDate}

                                    <br>

                                    <span class="text-muted">
                                        to
                                    </span>

                                    <br>

                                    ${bill.checkOutDate}

                                </td>

                                <td>

                                    <strong>
                                        ₹ ${bill.billAmount}
                                    </strong>

                                </td>

                                <td>

                                    <c:choose>

                                        <c:when test="${bill.paymentStatus == 'PAID'}">

                                            <span class="badge bg-success">
                                                PAID
                                            </span>

                                        </c:when>

                                        <c:when test="${bill.paymentStatus == 'FAILED'}">

                                            <span class="badge bg-danger">
                                                FAILED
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

                                    <c:choose>

                                        <c:when test="${not empty bill.paymentMethod}">
                                            ${bill.paymentMethod}
                                        </c:when>

                                        <c:otherwise>
                                            -
                                        </c:otherwise>

                                    </c:choose>

                                </td>

                                <td>

                                    <c:choose>

                                        <c:when test="${not empty bill.paymentDate}">
                                            ${bill.paymentDate}
                                        </c:when>

                                        <c:otherwise>
                                            -
                                        </c:otherwise>

                                    </c:choose>

                                </td>

                            </tr>

                        </c:forEach>


                        <c:if test="${empty bills}">

                            <tr>

                                <td colspan="8"
                                    class="text-center text-muted py-4">

                                    No bills available.

                                </td>

                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>


            <div class="mt-3">

                <a href="customerDashboard.jsp"
                   class="btn btn-secondary">

                    Back to Dashboard

                </a>

            </div>

        </div>

    </div>

</div>


<script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>