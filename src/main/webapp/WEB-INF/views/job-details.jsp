<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${job.title}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/jobs">
            Freelancer Workspace
        </a>
        <div class="ms-auto text-white-50 small">
            ${sessionScope.userName} |
            <a href="${pageContext.request.contextPath}/logout" class="link-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-4">
    <a href="${pageContext.request.contextPath}/jobs"
       class="btn btn-sm btn-outline-secondary mb-3">&larr; Back to jobs</a>

    <div class="card border-0 shadow-sm mb-4">
        <div class="card-body">
            <h3 class="card-title mb-2">${job.title}</h3>
            <p class="text-muted mb-3">Client: ${job.client.fullName}</p>
            <p class="mb-3">${job.description}</p>
            <p class="small text-muted mb-0">
                Budget:
                <c:choose>
                    <c:when test="${job.budget != null}">
                        AED ${job.budget}
                    </c:when>
                    <c:otherwise>Not specified</c:otherwise>
                </c:choose>
                &nbsp;•&nbsp;
                Deadline: <c:out value="${job.deadline}" default="-" />
                &nbsp;•&nbsp;
                Status: <span class="badge bg-secondary">${job.status}</span>
            </p>
        </div>
    </div>
</div>
</body>
</html>
