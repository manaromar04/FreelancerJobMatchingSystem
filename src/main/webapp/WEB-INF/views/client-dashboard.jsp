<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Client Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <span class="navbar-brand">Client Workspace</span>
        <div class="ms-auto text-white-50 small">
            Logged in as: ${sessionScope.userName}
            &nbsp;|&nbsp;
            <a href="${pageContext.request.contextPath}/logout" class="link-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-4">
    <h3 class="mb-1">Client Dashboard</h3>
    <p class="text-muted mb-3">Create and manage your job postings.</p>

    <!-- Flash message -->
    <c:if test="${not empty sessionScope.flashSuccess}">
        <div class="alert alert-success py-2 small">${sessionScope.flashSuccess}</div>
        <c:remove var="flashSuccess" scope="session"/>
    </c:if>

    <!-- Stats cards -->
    <div class="row g-3 mb-4">
        <div class="col-md-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="small text-muted text-uppercase mb-1">Open jobs</div>
                    <h4 class="mb-0">${openJobs}</h4>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="small text-muted text-uppercase mb-1">In progress</div>
                    <h4 class="mb-0">${inProgressJobs}</h4>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="small text-muted text-uppercase mb-1">Completed</div>
                    <h4 class="mb-0">${completedJobs}</h4>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="small text-muted text-uppercase mb-1">Contracts</div>
                    <h4 class="mb-0">${clientContracts}</h4>
                </div>
            </div>
        </div>
    </div>

    <!-- Main actions -->
    <div class="mb-4">
        <a href="${pageContext.request.contextPath}/client/jobs"
           class="btn btn-primary me-2">Post / manage jobs</a>
        <a href="${pageContext.request.contextPath}/client/contracts"
           class="btn btn-outline-primary">View contracts</a>
    </div>

    <!-- Notifications / recent bids -->
    <div class="row">
        <div class="col-md-7">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title mb-3">Recent bids on your jobs</h5>

                    <c:if test="${empty recentClientBids}">
                        <p class="text-muted mb-0 small">No recent bids yet. Once freelancers start bidding, they will appear here.</p>
                    </c:if>

                    <c:if test="${not empty recentClientBids}">
                        <ul class="list-unstyled mb-0 small">
                            <c:forEach items="${recentClientBids}" var="b">
                                <li class="mb-2">
                                    <strong>${b.freelancer.fullName}</strong>
                                    bid
                                    <c:if test="${b.bidAmount != null}">
                                        AED ${b.bidAmount}
                                    </c:if>
                                    on <em>${b.job.title}</em>.
                                    <span class="badge
                                        <c:choose>
                                            <c:when test="${b.status == 'ACCEPTED'}">bg-success</c:when>
                                            <c:when test="${b.status == 'REJECTED'}">bg-secondary</c:when>
                                            <c:otherwise>bg-info text-dark</c:otherwise>
                                        </c:choose>">
                                        ${b.status}
                                    </span>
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
