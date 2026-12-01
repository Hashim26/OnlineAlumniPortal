
<%@ page import="java.sql.*" %>
<%@ page import="com.alumni.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    long currentUserId = (Long) session.getAttribute("userId");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Alumni Connect | Alumni Directory</title>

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

        .alumni-card {
            border: none;
            border-radius: 14px;
            transition: 0.3s;
        }

        .alumni-card:hover {
            transform: translateY(-4px);
        }

        .avatar {
            width: 55px;
            height: 55px;
            border-radius: 50%;
            background: #dbeafe;
            color: #1e40af;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            font-weight: bold;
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

    <h2 class="page-heading mb-2">Alumni Directory</h2>
    <p class="text-muted mb-4">
        Discover and explore your fellow alumni.
    </p>

    <div class="row g-4">

    <%
        String sql = "SELECT id, full_name, email FROM users "
                   + "WHERE active = 1 AND role = 'ALUMNI' AND id <> ? "
                   + "ORDER BY full_name";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setLong(1, currentUserId);

            try (ResultSet rs = ps.executeQuery()) {

                boolean found = false;

                while (rs.next()) {
                    found = true;

                    String name = rs.getString("full_name");
                    String email = rs.getString("email");
                    String initial = name.substring(0, 1).toUpperCase();
    %>

        <div class="col-md-4">
            <div class="card alumni-card shadow-sm p-4 h-100">

                <div class="d-flex align-items-center gap-3 mb-3">
                    <div class="avatar"><%= initial %></div>

                    <div>
                        <h5 class="mb-1"><%= name %></h5>
                        <span class="badge bg-primary">Alumni</span>
                    </div>
                </div>

                <p class="text-muted mb-0">
                    <%= email %>
                </p>

            </div>
        </div>

    <%
                }

                if (!found) {
    %>

        <div class="col-12">
            <div class="alert alert-info">
                No other alumni registered yet. Invite your friends to join!
            </div>
        </div>

    <%
                }
            }

        } catch (Exception e) {
    %>

        <div class="col-12">
            <div class="alert alert-danger">
                Unable to load alumni directory.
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
