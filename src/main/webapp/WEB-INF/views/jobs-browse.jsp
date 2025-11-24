<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Available Jobs</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">Freelancer Workspace</a>
        <div class="ms-auto text-white-50 small">
            ${sessionScope.userName} |
            <a href="${pageContext.request.contextPath}/logout" class="link-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-4">
    <c:if test="${not empty sessionScope.flashSuccess}">
        <div class="alert alert-success py-2 small">${sessionScope.flashSuccess}</div>
        <c:remove var="flashSuccess" scope="session"/>
    </c:if>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 class="mb-0">Open Jobs</h4>
        <c:if test="${param.success == '1'}">
            <span class="badge bg-success">Bid submitted</span>
        </c:if>
    </div>

    <c:if test="${empty jobs}">
        <p class="text-muted">No open jobs at the moment.</p>
    </c:if>

    <c:if test="${not empty jobs}">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                <tr>
                    <th>Title</th>
                    <th>Client</th>
                    <th>Budget</th>
                    <th>Deadline</th>
                    <th></th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${jobs}" var="job">
                    <tr>
                        <td>
                            <a href="${pageContext.request.contextPath}/job/details?id=${job.id}">
                                ${job.title}
                            </a>
                        </td>
                        <td>${job.client.fullName}</td>
                        <td>
                            <c:choose>
                                <c:when test="${job.budget != null}">
                                    AED ${job.budget}
                                </c:when>
                                <c:otherwise>-</c:otherwise>
                            </c:choose>
                        </td>
                        <td><c:out value="${job.deadline}" default="-" /></td>
                        <td style="width: 280px;">
                            <form action="${pageContext.request.contextPath}/bids"
                                  method="post" class="d-flex flex-column gap-1">
                                <input type="hidden" name="jobId" value="${job.id}">

                                <input type="number"
                                       name="bidAmount"
                                       class="form-control form-control-sm"
                                       step="0.01"
                                       placeholder="Bid amount (AED)"
                                       required>

                                <textarea name="coverLetter"
                                          class="form-control form-control-sm"
                                          rows="2"
                                          placeholder="Short cover letter (why you’re a good fit)"></textarea>

                                <button class="btn btn-sm btn-success mt-1" type="submit">
                                    Submit bid
                                </button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </c:if>
</div>
</body>
</html>
