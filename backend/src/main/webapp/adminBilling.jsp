<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Billing Management</title>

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

<body>

<div class="container-fluid mt-4">

    <div class="card shadow-sm border-0">

        <div class="card-body p-4">

            <h2 class="fw-bold mb-4">
                Billing & Payment Management
            </h2>

            <!-- Messages -->

            <c:if test="${param.success == 'created'}">

                <div class="alert alert-success">
                    Bill created successfully.
                </div>

            </c:if>

            <c:if test="${param.success == 'payment'}">

                <div class="alert alert-success">
                    Payment updated successfully.
                </div>

            </c:if>

            <c:if test="${param.error == 'booking'}">

                <div class="alert alert-danger">
                    Booking not found.
                </div>

            </c:if>

            <c:if test="${param.error == 'notconfirmed'}">

                <div class="alert alert-warning">
                    Bill can be created only for confirmed bookings.
                </div>

            </c:if>

            <c:if test="${param.error == 'exists'}">

                <div class="alert alert-warning">
                    Bill already exists for this booking.
                </div>

            </c:if>

            <c:if test="${param.error == 'failed'}">

                <div class="alert alert-danger">
                    Operation failed.
                </div>

            </c:if>

            <c:if test="${param.error == 'payment'}">

                <div class="alert alert-danger">
                    Payment update failed.
                </div>

            </c:if>


            <!-- Create Bill -->

            <div class="card mb-4 border">

                <div class="card-body">

                    <h5 class="fw-bold mb-3">
                        Generate Bill
                    </h5>

                    <form action="adminBilling" method="post"
                          class="row g-3">

                        <input type="hidden"
                               name="action"
                               value="CREATE">

                        <div class="col-md-4">

                            <label class="form-label">
                                Booking ID
                            </label>

                            <input type="number"
                                   name="bookingId"
                                   class="form-control"
                                   placeholder="Enter Booking ID"
                                   required>

                        </div>

                        <div class="col-md-2 d-flex align-items-end">

                            <button type="submit"
                                    class="btn btn-primary w-100">

                                Generate Bill

                            </button>

                        </div>

                    </form>

                </div>

            </div>


            <!-- Bills Table -->

            <div class="table-responsive">

                <table class="table table-bordered table-hover align-middle">

                    <thead class="table-dark">

                        <tr>

                            <th>Bill ID</th>

                            <th>Booking ID</th>

                            <th>Customer</th>

                            <th>Room</th>

                            <th>Stay</th>

                            <th>Amount</th>

                            <th>Payment Status</th>

                            <th>Payment Method</th>

                            <th>Payment Date</th>

                            <th>Action</th>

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
                                        ${bill.customerName}
                                    </strong>

                                    <br>

                                    <small class="text-muted">
                                        ${bill.customerEmail}
                                    </small>

                                </td>

                                <td>

                                    ${bill.roomNumber}

                                    <br>

                                    <small class="text-muted">
                                        ${bill.roomType}
                                    </small>

                                </td>

                                <td>

                                    ${bill.checkInDate}

                                    <br>

                                    to

                                    <br>

                                    ${bill.checkOutDate}

                                </td>

                                <td>

                                    ₹ ${bill.billAmount}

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

                                    ${bill.paymentMethod}

                                </td>

                                <td>

                                    ${bill.paymentDate}

                                </td>

                                <td>

                                    <form action="adminBilling"
                                          method="post">

                                        <input type="hidden"
                                               name="action"
                                               value="UPDATE_PAYMENT">

                                        <input type="hidden"
                                               name="billId"
                                               value="${bill.billId}">


                                        <select name="paymentStatus"
                                                class="form-select form-select-sm mb-2"
                                                required>

                                            <option value="PENDING"
                                                ${bill.paymentStatus == 'PENDING' ? 'selected' : ''}>
                                                PENDING
                                            </option>

                                            <option value="PAID"
                                                ${bill.paymentStatus == 'PAID' ? 'selected' : ''}>
                                                PAID
                                            </option>

                                            <option value="FAILED"
                                                ${bill.paymentStatus == 'FAILED' ? 'selected' : ''}>
                                                FAILED
                                            </option>

                                        </select>


                                        <select name="paymentMethod"
                                                class="form-select form-select-sm mb-2">

                                            <option value="">
                                                Select Method
                                            </option>

                                            <option value="CASH">
                                                CASH
                                            </option>

                                            <option value="CARD">
                                                CARD
                                            </option>

                                            <option value="UPI">
                                                UPI
                                            </option>

                                            <option value="ONLINE">
                                                ONLINE
                                            </option>

                                        </select>


                                        <button type="submit"
                                                class="btn btn-sm btn-success w-100">

                                            Update

                                        </button>

                                    </form>

                                </td>

                            </tr>

                        </c:forEach>


                        <c:if test="${empty bills}">

                            <tr>

                                <td colspan="10"
                                    class="text-center text-muted py-4">

                                    No bills available.

                                </td>

                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>


            <div class="mt-3">

                <a href="adminDashboard.jsp"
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