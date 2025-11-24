<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Freelancer Job Matching Platform</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        main {
            flex: 1;
        }
        .hero {
            background: radial-gradient(circle at top left, #0d6efd 0, #6610f2 40%, #111827 100%);
            color: #fff;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <span class="navbar-brand fw-semibold">Freelancer Job Matching</span>
        <div class="ms-auto">
            <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-light me-2">Sign in</a>
            <a href="${pageContext.request.contextPath}/register" class="btn btn-primary">Get started</a>
        </div>
    </div>
</nav>

<main>
    <section class="hero py-5">
        <div class="container py-4">
            <div class="row align-items-center g-4">
                <div class="col-md-6">
                    <h1 class="display-5 fw-semibold mb-3">
                        Connect student freelancers with real clients.
                    </h1>
                    <p class="lead mb-4">
                        Post projects, receive bids, and collaborate securely in a simple web platform
                        designed for your Web Technologies course — and ready to evolve into a real product.
                    </p>
                    <a href="${pageContext.request.contextPath}/register" class="btn btn-light btn-lg me-2">
                        I’m new – create an account
                    </a>
                    <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-light btn-lg">
                        I already have an account
                    </a>
                </div>
                <div class="col-md-6">
                    <div class="card border-0 shadow-lg">
                        <div class="card-body">
                            <h5 class="card-title">How it works</h5>
                            <ol class="mb-0">
                                <li>Clients post jobs with budget & deadlines.</li>
                                <li>Freelancers browse open jobs and submit bids.</li>
                                <li>Clients compare bids, accept one, and start a contract.</li>
                                <li>Admin monitors users, jobs and platform activity.</li>
                            </ol>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="py-5 bg-light">
        <div class="container">
            <h3 class="mb-4 text-center">Why this platform?</h3>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body">
                            <h6 class="fw-semibold mb-2">Realistic workflow</h6>
                            <p class="mb-0 text-muted">
                                Role-based access (admin, client, freelancer), job lifecycle,
                                bids and contracts mimic real freelance marketplaces.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body">
                            <h6 class="fw-semibold mb-2">Secure by design</h6>
                            <p class="mb-0 text-muted">
                                Authentication filter, session management and role checks
                                protect critical pages and actions.
                            </p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card border-0 shadow-sm h-100">
                        <div class="card-body">
                            <h6 class="fw-semibold mb-2">Built for demos</h6>
                            <p class="mb-0 text-muted">
                                Seed users and data allow you to demonstrate the full flow
                                in under two minutes during presentations.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</main>

<footer class="py-3 border-top bg-white">
    <div class="container text-center text-muted small">
        Freelancer Job Matching &copy; ${pageContext.request.serverName}
    </div>
</footer>
</body>
</html>
