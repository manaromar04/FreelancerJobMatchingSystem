<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Create account</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">Freelancer Job Matching</a>
        <div class="ms-auto">
            <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-light btn-sm">
                Sign in
            </a>
        </div>
    </div>
</nav>

<div class="container py-5">
    <c:if test="${not empty sessionScope.flashSuccess}">
        <div class="alert alert-success py-2 small">${sessionScope.flashSuccess}</div>
        <c:remove var="flashSuccess" scope="session"/>
    </c:if>

    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            <div class="card border-0 shadow-sm">
                <div class="card-body p-4">
                    <h4 class="mb-3">Create your account</h4>
                    <p class="text-muted small mb-3">
                        Choose whether you want to post jobs as a client or offer services as a freelancer.
                    </p>

                    <c:if test="${not empty error}">
                        <div class="alert alert-danger py-2 small">${error}</div>
                    </c:if>
                    <c:if test="${not empty success}">
                        <div class="alert alert-success py-2 small">${success}</div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/register">
                        <div class="mb-3">
                            <label class="form-label">Full name</label>
                            <input type="text" name="fullName" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" name="email" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Password</label>
                            <input type="password" name="password" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Account type</label>
                            <select name="role" class="form-select" required>
                                <option value="">-- Select --</option>
                                <option value="CLIENT">Client – I post jobs</option>
                                <option value="FREELANCER">Freelancer – I apply to jobs</option>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-primary w-100">Create account</button>
                    </form>

                    <p class="small text-muted mt-3 mb-0">
                        Already registered?
                        <a href="${pageContext.request.contextPath}/login">Sign in here</a>.
                    </p>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
