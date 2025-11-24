<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Freelancer Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container">
        <span class="navbar-brand">Freelancer Workspace</span>
        <div class="ms-auto text-white-50 small">
            Logged in as: ${sessionScope.userName}
            &nbsp;|&nbsp;
            <a href="${pageContext.request.contextPath}/logout" class="link-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-4">
    <h3 class="mb-1">Freelancer Dashboard</h3>
    <p class="text-muted mb-3">Browse open jobs and manage your bids.</p>

    <!-- Flash message -->
    <c:if test="${not empty sessionScope.flashSuccess}">
        <div class="alert alert-success py-2 small">${sessionScope.flashSuccess}</div>
        <c:remove var="flashSuccess" scope="session"/>
    </c:if>

    <!-- Stats cards -->
    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="small text-muted text-uppercase mb-1">Total bids</div>
                    <h4 class="mb-0">${totalBids}</h4>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="small text-muted text-uppercase mb-1">Accepted bids</div>
                    <h4 class="mb-0">${acceptedBids}</h4>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="small text-muted text-uppercase mb-1">Contracts</div>
                    <h4 class="mb-0">${freelancerContracts}</h4>
                </div>
            </div>
        </div>
    </div>

    <!-- Main actions -->
    <div class="mb-4">
        <a href="${pageContext.request.contextPath}/jobs"
           class="btn btn-success me-2">Browse open jobs</a>
        <a href="${pageContext.request.contextPath}/freelancer/contracts"
           class="btn btn-outline-success">View contracts</a>
    </div>

    <!-- Notifications / recent contracts -->
    <div class="row">
        <div class="col-md-7">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <h5 class="card-title mb-3">Recent contracts</h5>

                    <c:if test="${empty recentContracts}">
                        <p class="text-muted mb-0 small">No contracts yet. Keep bidding on projects that match your skills.</p>
                    </c:if>

                    <c:if test="${not empty recentContracts}">
                        <ul class="list-unstyled mb-0 small">
                            <c:forEach items="${recentContracts}" var="c">
                                <li class="mb-2">
                                    You were hired for
                                    <strong>${c.job.title}</strong>
                                    by ${c.job.client.fullName}.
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
