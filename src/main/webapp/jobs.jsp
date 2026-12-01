
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.alumni.DBConnection" %>

<%!
    public String escapeHtml(String value) {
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

    request.setCharacterEncoding("UTF-8");

    String search = request.getParameter("search");
    String location = request.getParameter("location");
    String type = request.getParameter("type");

    if (search == null) search = "";
    if (location == null) location = "";
    if (type == null) type = "";

    search = search.trim();
    location = location.trim();
    type = type.trim();

    List<String> locations = new ArrayList<String>();
    List<String> jobTypes = new ArrayList<String>();
    List<Map<String, String>> jobs = new ArrayList<Map<String, String>>();

    String errorMessage = "";

    try (Connection con = DBConnection.getConnection()) {

        // Load available locations
        String locationSql =
            "SELECT DISTINCT location FROM opportunities " +
            "WHERE location IS NOT NULL AND location <> '' ORDER BY location";

        try (PreparedStatement ps = con.prepareStatement(locationSql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                locations.add(rs.getString("location"));
            }
        }

        // Load available job types
        String typeSql =
            "SELECT DISTINCT job_type FROM opportunities " +
            "WHERE job_type IS NOT NULL AND job_type <> '' ORDER BY job_type";

        try (PreparedStatement ps = con.prepareStatement(typeSql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                jobTypes.add(rs.getString("job_type"));
            }
        }

        // Build job search query
        StringBuilder sql = new StringBuilder(
            "SELECT id, company, position, description, location, salary, " +
            "job_type, skills, qualification, experience, deadline, apply_url " +
            "FROM opportunities WHERE 1=1"
        );

        List<String> params = new ArrayList<String>();

        if (!search.isEmpty()) {
            sql.append(" AND (company LIKE ? OR position LIKE ? OR skills LIKE ?)");
            String keyword = "%" + search + "%";
            params.add(keyword);
            params.add(keyword);
            params.add(keyword);
        }

        if (!location.isEmpty()) {
            sql.append(" AND location = ?");
            params.add(location);
        }

        if (!type.isEmpty()) {
            sql.append(" AND job_type = ?");
            params.add(type);
        }

        sql.append(" ORDER BY id DESC");

        try (PreparedStatement ps = con.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                ps.setString(i + 1, params.get(i));
            }

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Map<String, String> job = new HashMap<String, String>();

                    job.put("id", rs.getString("id"));
                    job.put("company", rs.getString("company"));
                    job.put("position", rs.getString("position"));
                    job.put("description", rs.getString("description"));
                    job.put("location", rs.getString("location"));
                    job.put("salary", rs.getString("salary"));
                    job.put("job_type", rs.getString("job_type"));
                    job.put("skills", rs.getString("skills"));
                    job.put("qualification", rs.getString("qualification"));
                    job.put("experience", rs.getString("experience"));

                    // Explicit java.sql.Date avoids the ambiguous Date error
                    java.sql.Date deadline = rs.getDate("deadline");

                    String deadlineText = "";

                    if (deadline != null) {
                        deadlineText =
                            new SimpleDateFormat("dd MMM yyyy").format(deadline);
                    }

                    job.put("deadline", deadlineText);

                    String applyUrl = rs.getString("apply_url");

                    boolean validUrl = applyUrl != null &&
                        (applyUrl.startsWith("http://") ||
                         applyUrl.startsWith("https://"));

                    job.put("apply_url", validUrl ? applyUrl : "");

                    jobs.add(job);
                }
            }
        }

    } catch (Exception e) {
        application.log("Error loading job opportunities", e);
        errorMessage = "Unable to load job opportunities. Please try again.";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Job Opportunities | Alumni Connect</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background: #f4f7fc;
            font-family: Arial, sans-serif;
            color: #253047;
        }

        .navbar {
            background: #14213d;
            padding: 15px 0;
        }

        .navbar-brand {
            color: white !important;
            font-size: 23px;
            font-weight: bold;
        }

        .navbar a {
            color: #e8eefc;
            text-decoration: none;
            margin-left: 20px;
        }

        .page-header {
            background: linear-gradient(120deg, #14213d, #315b9b);
            color: white;
            padding: 45px 0;
            margin-bottom: 30px;
        }

        .page-header h1 {
            font-weight: bold;
        }

        .filter-card {
            background: white;
            border-radius: 14px;
            padding: 22px;
            box-shadow: 0 4px 18px rgba(0,0,0,0.05);
            margin-bottom: 25px;
        }

        .job-card {
            background: white;
            border: 1px solid #e8edf5;
            border-radius: 14px;
            padding: 25px;
            margin-bottom: 20px;
            transition: 0.2s;
        }

        .job-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 24px rgba(0,0,0,0.07);
        }

        .company-name {
            color: #315b9b;
            font-size: 14px;
            font-weight: bold;
            text-transform: uppercase;
        }

        .job-title {
            font-size: 22px;
            font-weight: bold;
            margin: 7px 0;
        }

        .job-description {
            color: #68758a;
            line-height: 1.6;
            margin-top: 15px;
        }

        .job-info {
            color: #64748b;
            font-size: 14px;
            margin-top: 15px;
        }

        .job-info span {
            display: inline-block;
            margin-right: 18px;
            margin-bottom: 8px;
        }

        .tag {
            display: inline-block;
            background: #edf3ff;
            color: #315b9b;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            margin: 4px 4px 4px 0;
        }

        .apply-btn {
            background: #315b9b;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 10px 20px;
            text-decoration: none;
            display: inline-block;
            font-weight: bold;
        }

        .apply-btn:hover {
            background: #203f70;
            color: white;
        }

        .empty-state {
            background: white;
            border-radius: 14px;
            padding: 50px 20px;
            text-align: center;
        }

        .form-control, .form-select {
            padding: 11px;
            border-radius: 8px;
        }

        footer {
            color: #8490a3;
            text-align: center;
            padding: 25px;
        }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="dashboard.jsp">Alumni Connect</a>

        <div class="ms-auto">
            <a href="dashboard.jsp">Dashboard</a>
            <a href="alumni.jsp">Alumni</a>
            <a href="jobs.jsp">Jobs</a>
            <a href="LogoutServlet">Logout</a>
        </div>
    </div>
</nav>

<section class="page-header">
    <div class="container">
        <h1>Job Opportunities</h1>
        <p class="mb-0">
            Discover career opportunities and take the next step in your career.
        </p>
    </div>
</section>

<div class="container pb-4">

    <% if (!errorMessage.isEmpty()) { %>
        <div class="alert alert-danger">
            <%= escapeHtml(errorMessage) %>
        </div>
    <% } %>

    <div class="filter-card">
        <h5 class="fw-bold mb-3">Find Your Opportunity</h5>

        <form method="get" action="jobs.jsp">
            <div class="row g-3">

                <div class="col-md-4">
                    <label class="form-label">Search Jobs</label>
                    <input type="text"
                           name="search"
                           class="form-control"
                           placeholder="Company, job title or skills"
                           value="<%= escapeHtml(search) %>">
                </div>

                <div class="col-md-3">
                    <label class="form-label">Location</label>
                    <select name="location" class="form-select">
                        <option value="">All Locations</option>

                        <% for (String loc : locations) { %>
                            <option value="<%= escapeHtml(loc) %>"
                                <%= location.equals(loc) ? "selected" : "" %>>
                                <%= escapeHtml(loc) %>
                            </option>
                        <% } %>
                    </select>
                </div>

                <div class="col-md-3">
                    <label class="form-label">Job Type</label>
                    <select name="type" class="form-select">
                        <option value="">All Job Types</option>

                        <% for (String jobType : jobTypes) { %>
                            <option value="<%= escapeHtml(jobType) %>"
                                <%= type.equals(jobType) ? "selected" : "" %>>
                                <%= escapeHtml(jobType) %>
                            </option>
                        <% } %>
                    </select>
                </div>

                <div class="col-md-2 d-flex align-items-end">
                    <button type="submit" class="btn btn-primary w-100">
                        Search
                    </button>
                </div>

            </div>
        </form>

        <div class="mt-3">
            <a href="jobs.jsp" class="text-decoration-none">Clear Filters</a>
        </div>
    </div>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 class="fw-bold mb-0">Available Jobs</h4>
        <span class="text-secondary">
            <%= jobs.size() %> opportunities found
        </span>
    </div>

    <% if (jobs.isEmpty() && errorMessage.isEmpty()) { %>

        <div class="empty-state">
            <h4>No Jobs Found</h4>
            <p class="text-secondary">
                Try changing your search or filters to find opportunities.
            </p>
            <a href="jobs.jsp" class="apply-btn">View All Jobs</a>
        </div>

    <% } else { %>

        <% for (Map<String, String> job : jobs) { %>

            <div class="job-card">

                <div class="company-name">
                    <%= escapeHtml(job.get("company")) %>
                </div>

                <div class="job-title">
                    <%= escapeHtml(job.get("position")) %>
                </div>

                <div class="job-info">

                    <% if (job.get("location") != null &&
                           !job.get("location").isEmpty()) { %>
                        <span>Location:
                            <%= escapeHtml(job.get("location")) %>
                        </span>
                    <% } %>

                    <% if (job.get("job_type") != null &&
                           !job.get("job_type").isEmpty()) { %>
                        <span>Type:
                            <%= escapeHtml(job.get("job_type")) %>
                        </span>
                    <% } %>

                    <% if (job.get("salary") != null &&
                           !job.get("salary").isEmpty()) { %>
                        <span>Salary:
                            <%= escapeHtml(job.get("salary")) %>
                        </span>
                    <% } %>

                </div>

                <% if (job.get("description") != null &&
                       !job.get("description").isEmpty()) { %>
                    <p class="job-description">
                        <%= escapeHtml(job.get("description")) %>
                    </p>
                <% } %>

                <% if (job.get("skills") != null &&
                       !job.get("skills").isEmpty()) { %>
                    <div class="mt-2">
                        <strong>Skills:</strong><br>
                        <% for (String skill : job.get("skills").split(",")) { %>
                            <span class="tag">
                                <%= escapeHtml(skill.trim()) %>
                            </span>
                        <% } %>
                    </div>
                <% } %>

                <div class="job-info">

                    <% if (job.get("qualification") != null &&
                           !job.get("qualification").isEmpty()) { %>
                        <span>Qualification:
                            <%= escapeHtml(job.get("qualification")) %>
                        </span>
                    <% } %>

                    <% if (job.get("experience") != null &&
                           !job.get("experience").isEmpty()) { %>
                        <span>Experience:
                            <%= escapeHtml(job.get("experience")) %>
                        </span>
                    <% } %>

                    <% if (job.get("deadline") != null &&
                           !job.get("deadline").isEmpty()) { %>
                        <span>Deadline:
                            <%= escapeHtml(job.get("deadline")) %>
                        </span>
                    <% } %>

                </div>

                <div class="mt-3">
                    <% if (job.get("apply_url") != null &&
                           !job.get("apply_url").isEmpty()) { %>

                        <a href="<%= escapeHtml(job.get("apply_url")) %>"
                           target="_blank"
                           rel="noopener noreferrer"
                           class="apply-btn">
                            Apply Now
                        </a>

                    <% } else { %>

                        <button class="btn btn-secondary" disabled>
                            Application Link Unavailable
                        </button>

                    <% } %>
                </div>

            </div>

        <% } %>

    <% } %>

</div>

<footer>
    Alumni Connect | Online Alumni Networking Portal
</footer>

</body>
</html>
