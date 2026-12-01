
<%@ page import="java.sql.*" %>
<%@ page import="com.alumni.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Alumni Connect | Job Opportunities</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f1f5f9;
            font-family: Arial, sans-serif;
        }

        .navbar {
            background: #1e40af;
        }

        .page-heading {
            color: #1e40af;
            font-weight: bold;
        }

        .job-card {
            border: none;
            border-radius: 14px;
            transition: 0.3s;
        }

        .job-card:hover {
            transform: translateY(-4px);
        }

        .job-icon {
            width: 50px;
            height: 50px;
            background: #dbeafe;
            color: #1e40af;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 25px;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-dark shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="dashboard.jsp">Alumni Connect</a>
        <a href="dashboard.jsp" class="btn btn-light btn-sm">Dashboard</a>
    </div>
</nav>

<div class="container py-5">

    <h2 class="page-heading mb-2">Job Opportunities</h2>

    <p class="text-muted mb-4">
        Discover career opportunities and take your next professional step.
    </p>

    <div class="row g-4">

    <%
        String sql = "SELECT company, position, description "
                   + "FROM opportunities ORDER BY id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            boolean found = false;

            while (rs.next()) {
                found = true;
    %>

        <div class="col-md-6">
            <div class="card job-card shadow-sm p-4 h-100">

                <div class="d-flex align-items-center gap-3 mb-3">

                    <div class="job-icon">💼</div>

                    <div>
                        <h5 class="mb-1">
                            <%= rs.getString("position") %>
                        </h5>

                        <span class="text-primary fw-semibold">
                            <%= rs.getString("company") %>
                        </span>
                    </div>

                </div>

                <p class="text-muted">
                    <%= rs.getString("description") == null
                        ? "No description available."
                        : rs.getString("description") %>
                </p>

                <span class="badge bg-success align-self-start">
                    Opportunity
                </span>

            </div>
        </div>

    <%
            }

            if (!found) {
    %>

        <div class="col-12">
            <div class="alert alert-info">
                No job opportunities available currently.
            </div>
        </div>

    <%
            }

        } catch (Exception e) {
    %>

        <div class="col-12">
            <div class="alert alert-danger">
                Unable to load job opportunities.
            </div>
        </div>

    <%
            e.printStackTrace();
        }
    %>

    </div>

</div>

</body>
</html>
