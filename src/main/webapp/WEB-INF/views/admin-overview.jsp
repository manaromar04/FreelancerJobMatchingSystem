<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Overview</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">Admin Panel</a>
        <div class="ms-auto text-white-50 small">
            ${sessionScope.userName} |
            <a href="${pageContext.request.contextPath}/logout" class="link-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-4">
    <h4 class="mb-4">Platform overview</h4>

    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h6 class="text-muted text-uppercase small mb-1">Users</h6>
                    <h3 class="mb-0">${userCount}</h3>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h6 class="text-muted text-uppercase small mb-1">Jobs</h6>
                    <h3 class="mb-0">${jobCount}</h3>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h6 class="text-muted text-uppercase small mb-1">Bids</h6>
                    <h3 class="mb-0">${bidCount}</h3>
                </div>
            </div>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-md-6">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title">Recent Jobs</h5>
                    <c:if test="${empty recentJobs}">
                        <p class="text-muted mb-0">No jobs found.</p>
                    </c:if>
                    <c:if test="${not empty recentJobs}">
                        <ul class="list-group list-group-flush">
                            <c:forEach items="${recentJobs}" var="job">
                                <li class="list-group-item">
                                    <strong>${job.title}</strong><br>
                                    <small class="text-muted">
                                        Client: ${job.client.fullName} • Status: ${job.status}
                                    </small>
                                </li>
                            </c:forEach>
                        </ul>
                    </c:if>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title">Recent Bids</h5>
                    <c:if test="${empty recentBids}">
                        <p class="text-muted mb-0">No bids found.</p>
                    </c:if>
                    <c:if test="${not empty recentBids}">
                        <ul class="list-group list-group-flush">
                            <c:forEach items="${recentBids}" var="bid">
                                <li class="list-group-item">
                                    <strong>${bid.job.title}</strong><br>
                                    <small class="text-muted">
                                        Freelancer: ${bid.freelancer.fullName} • AED ${bid.bidAmount} • ${bid.status}
                                    </small>
                                </li>
                            </c:forEach>
                        </ul>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
