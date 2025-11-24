<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <span class="navbar-brand">Freelancer Admin</span>
        <div class="ms-auto text-white-50 small">
            Logged in as: ${sessionScope.userName}
            &nbsp;|&nbsp;
            <a href="${pageContext.request.contextPath}/logout" class="link-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-4">
    <h3 class="mb-3">Admin Dashboard</h3>
    <p class="text-muted">Overview of users, jobs and platform activity.</p>

    <div class="row g-3">
        <div class="col-md-4">
            <div class="card border-0 shadow-sm">
                <div class="row g-3 mb-4">
                    <div class="col-md-3">
                        <div class="card border-0 shadow-sm">
                            <div class="card-body">
                                <div class="text-muted small text-uppercase mb-1">Users</div>
                                <h4 class="mb-0">${userCount}</h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card border-0 shadow-sm">
                            <div class="card-body">
                                <div class="text-muted small text-uppercase mb-1">Jobs</div>
                                <h4 class="mb-0">${jobCount}</h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card border-0 shadow-sm">
                            <div class="card-body">
                                <div class="text-muted small text-uppercase mb-1">Bids</div>
                                <h4 class="mb-0">${bidCount}</h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card border-0 shadow-sm">
                            <div class="card-body">
                                <div class="text-muted small text-uppercase mb-1">Contracts</div>
                                <h4 class="mb-0">${contractCount}</h4>
                            </div>
                        </div>
                    </div>
                </div>

                <a href="${pageContext.request.contextPath}/admin/overview"
                   class="btn btn-dark">Detailed overview</a>
            </div>
        </div>
    </div>
</body>
</html>
