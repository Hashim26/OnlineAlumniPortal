
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String userName = (String) session.getAttribute("userName");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Alumni Connect | Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f1f5f9;
            font-family: Arial, sans-serif;
        }

        .navbar {
            background: #1e40af;
        }

        .welcome-card {
            background: linear-gradient(135deg, #2563eb, #1e40af);
            color: white;
            border-radius: 16px;
        }

        .feature-card {
            border: none;
            border-radius: 14px;
            transition: 0.3s;
        }

        .feature-card:hover {
            transform: translateY(-5px);
        }

        .feature-icon {
            font-size: 40px;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-dark shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="dashboard.jsp">
            Alumni Connect
        </a>

        <a href="logout" class="btn btn-light btn-sm">
            Logout
        </a>
    </div>
</nav>

<div class="container py-5">

    <div class="welcome-card shadow p-5 mb-5">
        <h2>Welcome, <%= userName %>!</h2>
        <p class="mb-0">
            Connect with your fellow alumni, explore career opportunities
            and grow your professional network.
        </p>
    </div>

    <h3 class="mb-4 fw-bold">Explore Your Network</h3>

    <div class="row g-4">

        <div class="col-md-6">
            <div class="card feature-card shadow-sm p-4 h-100">
                <div class="feature-icon">👨‍🎓</div>
                <h4 class="mt-3">Alumni Directory</h4>
                <p class="text-muted">
                    Discover fellow graduates and explore the alumni community.
                </p>
                <a href="alumni.jsp" class="btn btn-primary mt-auto">
                    View Alumni
                </a>
            </div>
        </div>

        <div class="col-md-6">
            <div class="card feature-card shadow-sm p-4 h-100">
                <div class="feature-icon">💼</div>
                <h4 class="mt-3">Job Opportunities</h4>
                <p class="text-muted">
                    Explore job openings and discover new career opportunities.
                </p>
                <a href="jobs.jsp" class="btn btn-primary mt-auto">
                    Explore Jobs
                </a>
            </div>
        </div>

    </div>

    <footer class="text-center text-muted mt-5">
        © 2026 Alumni Connect | Online Alumni Networking Portal
    </footer>

</div>

</body>
</html>
