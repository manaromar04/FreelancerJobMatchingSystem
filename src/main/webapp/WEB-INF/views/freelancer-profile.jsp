<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Freelancer Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">
            Freelancer Workspace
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

    <div class="row g-4">
        <div class="col-md-8">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <form method="post" action="${pageContext.request.contextPath}/freelancer/profile">
                        <div class="mb-3">
                            <label class="form-label">Full name</label>
                            <input type="text" name="fullName" class="form-control"
                                   value="${user.fullName}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Skills</label>
                            <textarea name="skills" rows="3" class="form-control"
                                      placeholder="e.g. Java, Spring, UI design">${profile.skills}</textarea>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Bio</label>
                            <textarea name="bio" rows="4" class="form-control"
                                      placeholder="Brief introduction about your experience.">${profile.bio}</textarea>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Hourly rate (AED)</label>
                            <input type="number" name="hourlyRate" step="0.01"
                                   class="form-control"
                                   value="${profile.hourlyRate}">
                        </div>
                        <button type="submit" class="btn btn-success">Save profile</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
