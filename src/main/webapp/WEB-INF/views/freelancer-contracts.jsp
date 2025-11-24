<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Contracts (Freelancer)</title>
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

    <h4 class="mb-3">My contracts</h4>

    <c:if test="${empty contracts}">
        <p class="text-muted">You don’t have any active contracts yet.</p>
    </c:if>

    <c:if test="${not empty contracts}">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                <tr>
                    <th>Job</th>
                    <th>Client</th>
                    <th>Start date</th>
                    <th>Status</th>
                    <th></th>
                </tr>
                </thead>
                <tbody>
                <c:forEach items="${contracts}" var="c">
                    <tr>
                        <td>${c.job.title}</td>
                        <td>${c.job.client.fullName}</td>
                        <td><c:out value="${c.startDate}" default="-"/></td>
                        <td>
                            <span class="badge
                                <c:choose>
                                    <c:when test="${c.status == 'ACTIVE'}">bg-success</c:when>
                                    <c:when test="${c.status == 'COMPLETED'}">bg-secondary</c:when>
                                    <c:otherwise>bg-warning text-dark</c:otherwise>
                                </c:choose>">
                                ${c.status}
                            </span>
                        </td>
                        <td class="text-end">
                            <a href="${pageContext.request.contextPath}/contract/messages?id=${c.id}"
                               class="btn btn-sm btn-outline-success">
                                Open chat
                            </a>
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
