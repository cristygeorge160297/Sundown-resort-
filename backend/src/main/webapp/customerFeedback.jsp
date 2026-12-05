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
					url('images/customerdash2.avif');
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
                Feedback & Reviews
            </h2>


            <!-- Success -->

            <c:if test="${param.success == 'created'}">

                <div class="alert alert-success">
                    Thank you! Your feedback has been submitted successfully.
                </div>

            </c:if>


            <!-- Rating Error -->

            <c:if test="${param.error == 'rating'}">

                <div class="alert alert-danger">
                    Please select a rating between 1 and 5.
                </div>

            </c:if>


            <!-- General Error -->

            <c:if test="${param.error == 'failed'}">

                <div class="alert alert-danger">
                    Failed to submit feedback. Please try again.
                </div>

            </c:if>


            <!-- Feedback Form -->

            <div class="card border mb-4">

                <div class="card-body">

                    <h5 class="fw-bold mb-3">
                        Share Your Experience
                    </h5>


                    <form action="customerFeedback"
                          method="post">


                        <!-- Rating -->

                        <div class="mb-3">

                            <label class="form-label fw-bold">
                                Rating
                            </label>

                            <select name="rating"
                                    class="form-select"
                                    required>

                                <option value="">
                                    Select Rating
                                </option>

                                <option value="5">
                                    5 - Excellent
                                </option>

                                <option value="4">
                                    4 - Very Good
                                </option>

                                <option value="3">
                                    3 - Good
                                </option>

                                <option value="2">
                                    2 - Fair
                                </option>

                                <option value="1">
                                    1 - Poor
                                </option>

                            </select>

                        </div>


                        <!-- Comments -->

                        <div class="mb-3">

                            <label class="form-label fw-bold">
                                Comments
                            </label>

                            <textarea
                                name="comments"
                                class="form-control"
                                rows="4"
                                maxlength="500"
                                placeholder="Write your feedback here..."
                                required></textarea>

                        </div>


                        <button type="submit"
                                class="btn btn-primary">

                            Submit Feedback

                        </button>

                    </form>

                </div>

            </div>


            <!-- Previous Feedback -->

            <h5 class="fw-bold mb-3">
                My Previous Feedback
            </h5>


            <div class="table-responsive">

                <table class="table table-bordered table-hover align-middle">

                    <thead class="table-dark">

                        <tr>

                            <th>Feedback ID</th>

                            <th>Rating</th>

                            <th>Comments</th>

                            <th>Date</th>

                        </tr>

                    </thead>


                    <tbody>

                        <c:forEach var="feedback"
                                   items="${feedbackList}">

                            <tr>

                                <td>
                                    ${feedback.feedbackId}
                                </td>


                                <td>

                                    <span class="badge bg-warning text-dark">

                                        ${feedback.rating} / 5

                                    </span>

                                </td>


                                <td>
                                    ${feedback.comments}
                                </td>


                                <td>
                                    ${feedback.feedbackDate}
                                </td>

                            </tr>

                        </c:forEach>


                        <c:if test="${empty feedbackList}">

                            <tr>

                                <td colspan="4"
                                    class="text-center text-muted">

                                    You have not submitted any feedback yet.

                                </td>

                            </tr>

                        </c:if>

                    </tbody>

                </table>

            </div>


            <!-- Back -->

            <div class="text-center mt-4">

                <a href="customerDashboard.jsp"
                   class="btn btn-secondary">

                    Back to Dashboard

                </a>

            </div>


        </div>

    </div>

</div>


</body>

</html>