<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Contract chat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .chat-container { max-height: 420px; overflow-y: auto; }
        .msg-me   { background-color: #0d6efd; color: #fff; }
        .msg-them { background-color: #f1f5f9; }
    </style>
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark
    <c:choose>
        <c:when test="${sessionScope.roleId == 3}">bg-success</c:when>
        <c:otherwise>bg-primary</c:otherwise>
    </c:choose>">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">
            Contract chat
        </a>
        <div class="ms-auto text-white-50 small">
            ${sessionScope.userName} |
            <a href="${pageContext.request.contextPath}/logout" class="link-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-4">
    <div class="mb-3">
        <strong>${contract.job.title}</strong><br>
        <small class="text-muted">
            Client: ${contract.job.client.fullName} •
            Freelancer: ${contract.freelancer.fullName} •
            Status: <span class="badge bg-secondary">${contract.status}</span>
        </small>
    </div>

    <div class="card border-0 shadow-sm mb-3">
        <div class="card-body chat-container">
            <c:if test="${empty messages}">
                <p class="text-muted small mb-0">No messages yet. Start the conversation below.</p>
            </c:if>

            <c:forEach items="${messages}" var="m">
                <c:set var="isMe" value="${m.sender.id == sessionScope.userId}" />
                <div class="d-flex mb-2
                    <c:if test='${isMe}'>justify-content-end</c:if>">
                    <div class="px-3 py-2 rounded-3 small
                        <c:if test='${isMe}'>msg-me</c:if>
                        <c:if test='${not isMe}'>msg-them</c:if>">
                        <div class="fw-semibold small">
                            <c:if test="${isMe}">You</c:if>
                            <c:if test="${not isMe}">${m.sender.fullName}</c:if>
                        </div>
                        <div>${m.content}</div>
                        <div class="text-muted mt-1" style="font-size: 0.7rem;">
                            ${m.createdAt}
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <form method="post" action="${pageContext.request.contextPath}/contract/messages">
        <input type="hidden" name="contractId" value="${contract.id}">
        <div class="input-group">
            <textarea name="content" rows="2" class="form-control"
                      placeholder="Type a message..." required></textarea>
            <button class="btn btn-primary" type="submit">Send</button>
        </div>
    </form>
</div>
</body>
</html>
