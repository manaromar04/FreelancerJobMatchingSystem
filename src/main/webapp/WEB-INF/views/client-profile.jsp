<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Client Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">
            Client Workspace
        </a>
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

    <h4 class="mb-3">My profile</h4>

    <div class="card border-0 shadow-sm">
        <div class="card-body">
            <form method="post" action="${pageContext.request.contextPath}/client/profile">
                <div class="mb-3">
                    <label class="form-label">Full name / Company name</label>
                    <input type="text" name="fullName" class="form-control"
                           value="${user.fullName}" required>
                </div>
                <button type="submit" class="btn btn-primary">Save profile</button>
            </form>
        </div>
    </div>
</div>
</body>
</html>
