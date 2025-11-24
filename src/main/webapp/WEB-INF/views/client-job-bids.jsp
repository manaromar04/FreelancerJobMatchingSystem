<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Bids for ${job.title}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/client/jobs">
            Client Workspace
        </a>
        <div class="ms-auto text-white-50 small">
            ${sessionScope.userName} |
            <a href="${pageContext.request.contextPath}/logout" class="link-light">Logout</a>
        </div>
    </div>
</nav>

<div class="container py-4">
    <div class="mb-3">
        <a href="${pageContext.request.contextPath}/client/jobs"
           class="btn btn-sm btn-outline-secondary">&larr; Back to My Jobs</a>
    </div>

    <div class="card border-0 shadow-sm mb-4">
        <div class="card-body">
            <h4 class="card-title mb-1">${job.title}</h4>
            <p class="text-muted mb-2">${job.description}</p>
            <div class="small text-muted">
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
            </div>
        </div>
    </div>

    <div class="card border-0 shadow-sm">
        <div class="card-body">
            <h5 class="card-title">Bids</h5>

            <c:if test="${empty bids}">
                <p class="text-muted mb-0">No bids have been placed for this job yet.</p>
            </c:if>

            <c:if test="${not empty bids}">
                <div class="table-responsive">
                    <table class="table align-middle">
                        <thead class="table-light">
                        <tr>
                            <th>Freelancer</th>
                            <th>Amount (AED)</th>
                            <th>Cover Letter</th>
                            <th>Status</th>
                            <th></th>
                        </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${bids}" var="bid">
                                <tr>
                                    <!-- Freelancer name -->
                                    <td>${bid.freelancer.fullName}</td>

                                    <!-- Amount -->
                                    <td>
                                        <c:choose>
                                            <c:when test="${bid.bidAmount != null}">
                                                AED ${bid.bidAmount}
                                            </c:when>
                                            <c:otherwise>-</c:otherwise>
                                        </c:choose>
                                    </td>

                                    <!-- Cover letter -->
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty bid.coverLetter}">
                                                ${bid.coverLetter}
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted small">No cover letter</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>

                                    <!-- Status -->
                                    <td>
                                        <span class="badge
                                            <c:choose>
                                                <c:when test="${bid.status == 'ACCEPTED'}">bg-success</c:when>
                                                <c:when test="${bid.status == 'REJECTED'}">bg-secondary</c:when>
                                                <c:otherwise>bg-info text-dark</c:otherwise>
                                            </c:choose>">
                                            ${bid.status}
                                        </span>
                                    </td>

                                    <!-- Actions: Accept / Reject -->
                                    <td class="text-end">
                                        <c:if test="${bid.status == 'PENDING' && job.status == 'OPEN'}">
                                            <form method="post"
                                                  action="${pageContext.request.contextPath}/client/accept-bid"
                                                  class="d-inline">
                                                <input type="hidden" name="bidId" value="${bid.id}">
                                                <button type="submit" class="btn btn-sm btn-success me-1">
                                                    Accept
                                                </button>
                                            </form>

                                            <form method="post"
                                                  action="${pageContext.request.contextPath}/client/reject-bid"
                                                  class="d-inline">
                                                <input type="hidden" name="bidId" value="${bid.id}">
                                                <button type="submit" class="btn btn-sm btn-outline-danger">
                                                    Reject
                                                </button>
                                            </form>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                    </table>
                </div>
            </c:if>
        </div>
    </div>
</div>
</body>
</html>
