<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Bid</title>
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
    <a href="${pageContext.request.contextPath}/freelancer/bids"
       class="btn btn-sm btn-outline-secondary mb-3">&larr; Back to My Bids</a>

    <div class="card border-0 shadow-sm">
        <div class="card-body">
            <h4 class="card-title mb-3">Edit Bid for: ${bid.job.title}</h4>

            <form method="post" action="${pageContext.request.contextPath}/freelancer/bid/edit">
                <input type="hidden" name="id" value="${bid.id}"/>

                <div class="mb-3">
                    <label class="form-label">Bid amount (AED)</label>
                    <input type="number" name="bidAmount" step="0.01"
                           class="form-control"
                           value="${bid.bidAmount}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Cover letter</label>
                    <textarea name="coverLetter" rows="4" class="form-control">${bid.coverLetter}</textarea>
                </div>

                <button type="submit" class="btn btn-success">Save changes</button>
            </form>
        </div>
    </div>
</div>
</body>
</html>
