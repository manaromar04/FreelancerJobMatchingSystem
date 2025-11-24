<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Bids</title>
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
    <h4 class="mb-3">My Bids</h4>
    <p class="text-muted">Track the status of your proposals on client jobs.</p>

    <c:if test="${empty bids}">
        <p class="text-muted">You haven’t placed any bids yet.</p>
    </c:if>

    <c:if test="${not empty bids}">
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>Job</th>
                        <th>Client</th>
                        <th>Amount (AED)</th>
                        <th>Status</th>
                        <th></th>
                    </tr>
                </thead>
                <tbody>
                <c:forEach items="${bids}" var="bid">
                    <tr>
                        <td>${bid.job.title}</td>
                        <td>${bid.job.client.fullName}</td>
                        <td>${bid.bidAmount}</td>
                        <td>
                            <span class="badge
                                <c:choose>
                                    <c:when test="${bid.status == 'ACCEPTED'}">bg-success</c:when>
                                    <c:when test="${bid.status == 'REJECTED'}">bg-danger</c:when>
                                    <c:otherwise>bg-secondary</c:otherwise>
                                </c:choose>">
                                ${bid.status}
                            </span>
                        </td>
                        <td class="text-end">
                            <c:if test="${bid.status == 'PENDING'}">
                                <a href="${pageContext.request.contextPath}/freelancer/bid/edit?id=${bid.id}"
                                   class="btn btn-sm btn-outline-secondary">
                                    Edit
                                </a>
                            </c:if>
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
