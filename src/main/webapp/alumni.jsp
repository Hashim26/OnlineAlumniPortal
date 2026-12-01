
<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.alumni.DBConnection" %>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Long currentUserId = (Long) session.getAttribute("userId");

    String search = request.getParameter("search");

    if (search == null) {
        search = "";
    }

    search = search.trim();

    List<String[]> alumniList = new ArrayList<>();
    boolean databaseError = false;

    String sql;

    if (search.isEmpty()) {
        sql = "SELECT id, full_name, email FROM users " +
              "WHERE active = 1 AND role = 'ALUMNI' AND id <> ? " +
              "ORDER BY full_name";
    } else {
        sql = "SELECT id, full_name, email FROM users " +
              "WHERE active = 1 AND role = 'ALUMNI' AND id <> ? " +
              "AND (full_name LIKE ? OR email LIKE ?) " +
              "ORDER BY full_name";
    }

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setLong(1, currentUserId);

        if (!search.isEmpty()) {
            ps.setString(2, "%" + search + "%");
            ps.setString(3, "%" + search + "%");
        }

        try (ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                alumniList.add(new String[] {
                    rs.getString("full_name"),
                    rs.getString("email")
                });
            }
        }

    } catch (Exception e) {
        databaseError = true;
        application.log("Alumni directory error", e);
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Alumni Directory | Alumni Connect</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f7fc;
            font-family: "Segoe UI", Arial, sans-serif;
            color: #202b40;
        }

        .navbar {
            background: #14213d;
            padding: 16px 30px;
        }

        .navbar-brand {
            font-size: 21px;
            font-weight: 750;
        }

        .navbar-brand span {
            color: #76a2ff;
        }

        .page-container {
            max-width: 1150px;
            margin: auto;
            padding: 40px 20px;
        }

        .page-heading {
            font-size: 29px;
            font-weight: 750;
        }

        .subtitle {
            color: #7b879b;
            font-size: 14px;
        }

        .search-box {
            background: white;
            padding: 22px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(20,33,61,.04);
            margin: 28px 0;
        }

        .search-input {
            border: 1px solid #e1e7f0;
            border-radius: 9px;
            padding: 12px 15px;
        }

        .search-input:focus {
            border-color: #315efb;
            box-shadow: 0 0 0 3px rgba(49,94,251,.1);
        }

        .search-btn {
            background: #315efb;
            border: none;
            border-radius: 9px;
            padding: 11px 22px;
            font-weight: 600;
        }

        .alumni-card {
            background: white;
            border: 1px solid #edf0f6;
            border-radius: 15px;
            padding: 23px;
            height: 100%;
            transition: .2s;
        }

        .alumni-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(20,33,61,.08);
        }

        .avatar {
            width: 58px;
            height: 58px;
            border-radius: 15px;
            background: #e6edff;
            color: #315efb;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 23px;
            font-weight: 800;
            margin-bottom: 17px;
        }

        .alumni-name {
            font-size: 17px;
            font-weight: 750;
            margin-bottom: 7px;
            overflow-wrap: anywhere;
        }

        .alumni-email {
            color: #7b879b;
            font-size: 13px;
            overflow-wrap: anywhere;
        }

        .member-badge {
            display: inline-block;
            background: #e9f8ef;
            color: #16834d;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            margin-top: 15px;
        }

        .result-heading {
            font-size: 17px;
            font-weight: 750;
        }

        .empty-state {
            background: white;
            border-radius: 15px;
            padding: 55px 20px;
            text-align: center;
        }

        .empty-icon {
            font-size: 35px;
            color: #315efb;
            font-weight: 800;
        }

        .footer {
            text-align: center;
            color: #99a4b5;
            padding: 35px 0 10px;
            font-size: 12px;
        }

        @media(max-width: 576px) {
            .page-container {
                padding: 25px 14px;
            }

            .navbar {
                padding: 14px;
            }

            .page-heading {
                font-size: 24px;
            }
        }
    </style>
</head>

<body>

<nav class="navbar navbar-dark">

    <a class="navbar-brand text-white" href="dashboard.jsp">
        ALUMNI <span>CONNECT.</span>
    </a>

    <div class="d-flex gap-2">

        <a href="dashboard.jsp" class="btn btn-outline-light btn-sm">
            Dashboard
        </a>

        <a href="logout" class="btn btn-outline-light btn-sm">
            Logout
        </a>

    </div>

</nav>

<div class="page-container">

    <h1 class="page-heading">Alumni Directory</h1>

    <p class="subtitle">
        Discover fellow graduates and grow your professional network.
    </p>

    <!-- SEARCH -->

    <div class="search-box">

        <form action="alumni.jsp" method="get">

            <div class="row g-2">

                <div class="col-md-9">

                    <input
                        type="text"
                        name="search"
                        class="form-control search-input"
                        placeholder="Search by alumni name or email..."
                        value="<%= escapeHtml(search) %>"
                    >

                </div>

                <div class="col-md-3 d-grid">

                    <button type="submit" class="btn btn-primary search-btn">
                        Search Alumni
                    </button>

                </div>

            </div>

        </form>

        <% if (!search.isEmpty()) { %>

            <div class="mt-3">
                <a href="alumni.jsp" class="text-decoration-none small">
                    Clear search
                </a>
            </div>

        <% } %>

    </div>

    <!-- RESULTS -->

    <div class="d-flex justify-content-between align-items-center mb-3">

        <h5 class="result-heading mb-0">
            <%= search.isEmpty() ? "Our Alumni Community" : "Search Results" %>
        </h5>

        <span class="text-secondary small">
            <%= alumniList.size() %> member(s) found
        </span>

    </div>

    <% if (databaseError) { %>

        <div class="alert alert-danger">
            Unable to load alumni. Please try again.
        </div>

    <% } else if (alumniList.isEmpty()) { %>

        <div class="empty-state">

            <div class="empty-icon">ALUMNI</div>

            <h5 class="mt-3">No alumni found</h5>

            <p class="text-secondary">
                <%= search.isEmpty()
                    ? "There are currently no other registered alumni."
                    : "Try searching with a different name or email address." %>
            </p>

            <% if (!search.isEmpty()) { %>
                <a href="alumni.jsp" class="btn btn-primary btn-sm">
                    View All Alumni
                </a>
            <% } %>

        </div>

    <% } else { %>

        <div class="row g-4">

            <% for (String[] alumni : alumniList) {

                String name = alumni[0] != null ? alumni[0] : "Alumni";
                String email = alumni[1] != null ? alumni[1] : "";

                String initial = name.trim().isEmpty()
                    ? "A"
                    : name.trim().substring(0, 1).toUpperCase();

            %>

                <div class="col-md-6 col-lg-4">

                    <div class="alumni-card">

                        <div class="avatar">
                            <%= escapeHtml(initial) %>
                        </div>

                        <div class="alumni-name">
                            <%= escapeHtml(name) %>
                        </div>

                        <div class="alumni-email">
                            <%= escapeHtml(email) %>
                        </div>

                        <span class="member-badge">
                            ALUMNI MEMBER
                        </span>

                    </div>

                </div>

            <% } %>

        </div>

    <% } %>

    <div class="footer">
        Alumni Connect &copy; 2026 | Online Alumni Networking Portal
    </div>

</div>

</body>
</html>
