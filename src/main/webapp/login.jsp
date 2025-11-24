<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Freelancer Job Matching - Login</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #0d6efd, #6610f2);
            font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
        }
        .auth-card {
            max-width: 420px;
            width: 100%;
            border-radius: 1.25rem;
            box-shadow: 0 20px 40px rgba(0,0,0,0.18);
        }
        .brand-badge {
            font-weight: 600;
            letter-spacing: 0.04em;
        }
    </style>
</head>
<body>

<div class="card auth-card border-0">
    <c:if test="${not empty sessionScope.flashSuccess}">
        <div class="alert alert-success py-2 small">${sessionScope.flashSuccess}</div>
        <c:remove var="flashSuccess" scope="session"/>
    </c:if>

    <div class="card-body p-4 p-md-5">
        <div class="mb-4 text-center">
            <span class="badge bg-primary-subtle text-primary brand-badge px-3 py-2">
                Freelancer Job Matching System
            </span>
            <h4 class="mt-3 mb-1 fw-semibold">Welcome back</h4>
            <p class="text-muted small mb-0">
                Sign in to manage jobs, bids and profiles.
            </p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger py-2 small">
                ${error}
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/login" class="needs-validation" novalidate>
            <div class="mb-3">
                <label for="email" class="form-label">Email address</label>
                <input type="email" name="email" id="email"
                       class="form-control" required
                       placeholder="you@example.com">
                <div class="invalid-feedback">Please enter your email.</div>
            </div>

            <div class="mb-3">
                <label for="password" class="form-label d-flex justify-content-between">
                    <span>Password</span>
                </label>
                <input type="password" name="password" id="password"
                       class="form-control" required placeholder="Enter your password">
                <div class="invalid-feedback">Password is required.</div>
            </div>

            <button type="submit" class="btn btn-primary w-100 mt-2">
                Sign in
            </button>
            <div class="text-center mt-3">
                <a href="${pageContext.request.contextPath}/" class="small">← Back to landing page</a>
            </div>


            <p class="text-muted text-center small mt-3 mb-0">
                Use one of the demo accounts:<br>
                admin@freelancer.com / password123<br>
                client1@example.com / client123<br>
                freelancer1@example.com / freelancer123
            </p>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // basic Bootstrap validation
    (function () {
        'use strict';
        const forms = document.querySelectorAll('.needs-validation');
        Array.prototype.slice.call(forms).forEach(function (form) {
            form.addEventListener('submit', function (event) {
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                form.classList.add('was-validated');
            }, false);
        });
    })();
</script>
</body>
</html>
