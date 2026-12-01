
<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.alumni.DBConnection" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String userName = (String) session.getAttribute("userName");
    int totalAlumni = 0;
    int totalJobs = 0;

    try (Connection con = DBConnection.getConnection()) {
        try (PreparedStatement ps = con.prepareStatement(
            "SELECT COUNT(*) FROM users WHERE active=1 AND role='ALUMNI'");
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) totalAlumni = rs.getInt(1);
        }

        try (PreparedStatement ps = con.prepareStatement(
            "SELECT COUNT(*) FROM opportunities");
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) totalJobs = rs.getInt(1);
        }
    } catch (Exception e) {
        application.log("Dashboard statistics error", e);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Dashboard | Alumni Connect</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
:root {
    --navy: #14213d;
    --blue: #315efb;
    --light: #f4f7fc;
    --muted: #7b879b;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: var(--light);
    font-family: "Segoe UI", Arial, sans-serif;
    color: #202b40;
}

.sidebar {
    width: 250px;
    height: 100vh;
    position: fixed;
    left: 0;
    top: 0;
    background: var(--navy);
    color: white;
    padding: 30px 20px;
    display: flex;
    flex-direction: column;
    z-index: 10;
}

.brand {
    font-size: 23px;
    font-weight: 750;
    letter-spacing: -.5px;
    margin-bottom: 48px;
}

.brand span {
    color: #76a2ff;
}

.nav-label {
    font-size: 11px;
    color: #9ba9c1;
    letter-spacing: 1.5px;
    margin: 0 12px 13px;
}

.side-link {
    display: flex;
    align-items: center;
    gap: 13px;
    padding: 13px 14px;
    margin-bottom: 8px;
    color: #c6d0e0;
    text-decoration: none;
    border-radius: 10px;
    font-size: 14px;
    transition: .2s;
}

.side-link:hover, .side-link.active {
    background: #29416c;
    color: white;
}

.side-icon {
    width: 27px;
    height: 27px;
    display: grid;
    place-items: center;
    border-radius: 8px;
    background: rgba(255,255,255,.1);
    font-size: 11px;
    font-weight: bold;
}

.sidebar-bottom {
    margin-top: auto;
}

.main {
    margin-left: 250px;
    padding: 30px 38px;
    max-width: 1600px;
}

.topbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 30px;
}

.page-title {
    font-size: 25px;
    font-weight: 750;
    margin: 0;
}

.page-subtitle {
    color: var(--muted);
    font-size: 13px;
    margin-top: 5px;
}

.user-chip {
    display: flex;
    align-items: center;
    gap: 12px;
    background: white;
    padding: 9px 15px;
    border-radius: 12px;
    box-shadow: 0 3px 15px rgba(20,33,61,.04);
}

.avatar {
    width: 39px;
    height: 39px;
    background: #dce7ff;
    color: #315efb;
    display: grid;
    place-items: center;
    border-radius: 50%;
    font-weight: 800;
}

.user-name {
    font-size: 13px;
    font-weight: 700;
}

.user-role {
    font-size: 11px;
    color: var(--muted);
}

.hero {
    background: linear-gradient(115deg, #183b8c, #315efb 70%, #6285ff);
    border-radius: 20px;
    padding: 35px 38px;
    color: white;
    position: relative;
    overflow: hidden;
    margin-bottom: 30px;
}

.hero:after {
    content: "";
    position: absolute;
    width: 260px;
    height: 260px;
    border: 35px solid rgba(255,255,255,.09);
    border-radius: 50%;
    right: 60px;
    top: -100px;
}

.hero h2 {
    font-size: 27px;
    font-weight: 750;
    margin-bottom: 10px;
}

.hero p {
    max-width: 550px;
    color: #e2eaff;
    font-size: 14px;
    line-height: 1.7;
    margin-bottom: 22px;
}

.hero-btn {
    background: white;
    color: #2349b5;
    font-size: 13px;
    font-weight: 700;
    padding: 11px 18px;
    border-radius: 9px;
    text-decoration: none;
    display: inline-block;
}

.section-heading {
    font-size: 17px;
    font-weight: 750;
    margin-bottom: 17px;
}

.section-description {
    font-size: 12px;
    color: var(--muted);
    margin-top: -11px;
    margin-bottom: 18px;
}

.stat-card {
    background: white;
    border: 1px solid #edf0f6;
    border-radius: 15px;
    padding: 22px;
    height: 100%;
    box-shadow: 0 5px 20px rgba(20,33,61,.035);
    transition: .2s;
}

.stat-card:hover, .feature-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 12px 25px rgba(20,33,61,.08);
}

.stat-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.stat-icon {
    width: 43px;
    height: 43px;
    display: grid;
    place-items: center;
    border-radius: 12px;
    font-size: 12px;
    font-weight: 800;
}

.icon-blue { background: #e6edff; color: #315efb; }
.icon-green { background: #e0f7ec; color: #15945d; }
.icon-purple { background: #f0eaff; color: #8056d9; }

.stat-value {
    font-size: 31px;
    font-weight: 800;
    margin-top: 17px;
    color: #17243c;
}

.stat-label {
    color: var(--muted);
    font-size: 13px;
}

.feature-card {
    background: white;
    border: 1px solid #edf0f6;
    border-radius: 16px;
    padding: 24px;
    height: 100%;
    transition: .2s;
}

.feature-tag {
    font-size: 10px;
    letter-spacing: 1px;
    font-weight: 800;
    color: #315efb;
    background: #eaf0ff;
    display: inline-block;
    padding: 6px 10px;
    border-radius: 20px;
}

.feature-card h5 {
    font-weight: 750;
    margin-top: 19px;
    font-size: 18px;
}

.feature-card p {
    font-size: 13px;
    line-height: 1.7;
    color: var(--muted);
    min-height: 44px;
}

.feature-link {
    text-decoration: none;
    font-size: 13px;
    font-weight: 750;
    color: #315efb;
}

.activity-card {
    background: white;
    border: 1px solid #edf0f6;
    border-radius: 15px;
    padding: 22px;
}

.activity-item {
    display: flex;
    align-items: flex-start;
    gap: 13px;
    padding: 14px 0;
    border-bottom: 1px solid #edf0f6;
}

.activity-item:last-child {
    border-bottom: 0;
}

.activity-dot {
    width: 9px;
    height: 9px;
    background: #315efb;
    border-radius: 50%;
    margin-top: 5px;
}

.activity-item strong {
    font-size: 13px;
}

.activity-item small {
    display: block;
    color: var(--muted);
    font-size: 12px;
    margin-top: 4px;
}

.footer {
    text-align: center;
    color: #99a4b5;
    font-size: 11px;
    padding: 35px 0 10px;
}

@media(max-width: 850px) {
    .sidebar {
        width: 75px;
        padding: 25px 10px;
    }

    .brand {
        font-size: 12px;
        text-align: center;
        margin-bottom: 35px;
    }

    .brand span {
        display: block;
    }

    .nav-label, .side-text {
        display: none;
    }

    .side-link {
        justify-content: center;
        padding: 12px 5px;
    }

    .main {
        margin-left: 75px;
        padding: 22px;
    }
}

@media(max-width: 550px) {
    .main {
        padding: 18px 13px;
    }

    .topbar {
        align-items: flex-start;
        gap: 12px;
    }

    .user-chip {
        padding: 6px;
    }

    .user-details {
        display: none;
    }

    .hero {
        padding: 25px 22px;
    }

    .hero h2 {
        font-size: 22px;
    }
}
</style>
</head>

<body>

<!-- SIDEBAR -->

<aside class="sidebar">

    <div class="brand">ALUMNI <span>CONNECT.</span></div>

    <div class="nav-label">MAIN MENU</div>

    <a href="dashboard.jsp" class="side-link active">
        <span class="side-icon">DB</span>
        <span class="side-text">Dashboard</span>
    </a>

    <a href="alumni.jsp" class="side-link">
        <span class="side-icon">AL</span>
        <span class="side-text">Alumni Directory</span>
    </a>

    <a href="jobs.jsp" class="side-link">
        <span class="side-icon">JB</span>
        <span class="side-text">Job Opportunities</span>
    </a>

    <div class="sidebar-bottom">
        <div class="nav-label">ACCOUNT</div>

        <a href="logout" class="side-link">
            <span class="side-icon">OUT</span>
            <span class="side-text">Logout</span>
        </a>
    </div>

</aside>

<!-- MAIN CONTENT -->

<main class="main">

    <div class="topbar">

        <div>
            <h1 class="page-title">Dashboard</h1>
            <div class="page-subtitle">
                Your alumni community overview
            </div>
        </div>

        <div class="user-chip">

            <div class="avatar">
                <%= userName != null && !userName.isEmpty()
                    ? userName.substring(0, 1).toUpperCase() : "A" %>
            </div>

            <div class="user-details">
                <div class="user-name">
                    <%= userName != null ? userName : "Alumni" %>
                </div>
                <div class="user-role">Community Member</div>
            </div>

        </div>

    </div>

    <!-- WELCOME BANNER -->

    <section class="hero">

        <h2>
            Welcome back, <%= userName != null ? userName : "Alumni" %>!
        </h2>

        <p>
            Your journey doesn't end at graduation.
            Reconnect with your classmates, discover new career opportunities
            and build meaningful professional relationships.
        </p>

        <a href="alumni.jsp" class="hero-btn">
            Explore Your Network &rarr;
        </a>

    </section>

    <!-- STATISTICS -->

    <h3 class="section-heading">Community Overview</h3>
    <p class="section-description">
        A quick look at your alumni platform
    </p>

    <div class="row g-3 mb-4">

        <div class="col-md-4">

            <div class="stat-card">

                <div class="stat-top">
                    <span class="stat-label">Registered Alumni</span>
                    <span class="stat-icon icon-blue">AL</span>
                </div>

                <div class="stat-value"><%= totalAlumni %></div>
                <div class="stat-label">Community members</div>

            </div>

        </div>

        <div class="col-md-4">

            <div class="stat-card">

                <div class="stat-top">
                    <span class="stat-label">Job Opportunities</span>
                    <span class="stat-icon icon-green">JB</span>
                </div>

                <div class="stat-value"><%= totalJobs %></div>
                <div class="stat-label">Available listings</div>

            </div>

        </div>

        <div class="col-md-4">

            <div class="stat-card">

                <div class="stat-top">
                    <span class="stat-label">Your Account</span>
                    <span class="stat-icon icon-purple">OK</span>
                </div>

                <div class="stat-value">Active</div>
                <div class="stat-label">Welcome to the community</div>

            </div>

        </div>

    </div>

    <!-- FEATURES -->

    <h3 class="section-heading mt-4">Explore Alumni Connect</h3>
    <p class="section-description">
        Everything you need to stay connected
    </p>

    <div class="row g-3">

        <div class="col-md-6">

            <div class="feature-card">

                <span class="feature-tag">NETWORKING</span>

                <h5>Alumni Directory</h5>

                <p>
                    Find fellow graduates, discover their profiles
                    and expand your professional network.
                </p>

                <a href="alumni.jsp" class="feature-link">
                    Browse Alumni &rarr;
                </a>

            </div>

        </div>

        <div class="col-md-6">

            <div class="feature-card">

                <span class="feature-tag">CAREER GROWTH</span>

                <h5>Job Opportunities</h5>

                <p>
                    Discover career opportunities, explore job details
                    and find your next professional step.
                </p>

                <a href="jobs.jsp" class="feature-link">
                    Find Opportunities &rarr;
                </a>

            </div>

        </div>

    </div>

    <!-- ACTIVITY -->

    <h3 class="section-heading mt-4">Platform Highlights</h3>

    <div class="activity-card">

        <div class="activity-item">
            <span class="activity-dot"></span>
            <div>
                <strong>Alumni Community</strong>
                <small>Connect with registered alumni through the directory.</small>
            </div>
        </div>

        <div class="activity-item">
            <span class="activity-dot"></span>
            <div>
                <strong>Career Opportunities</strong>
                <small>Explore job listings added to the platform.</small>
            </div>
        </div>

        <div class="activity-item">
            <span class="activity-dot"></span>
            <div>
                <strong>Secure User Access</strong>
                <small>Your account is protected by login and session management.</small>
            </div>
        </div>

    </div>

    <div class="footer">
        Alumni Connect &copy; 2026 | Online Alumni Networking Portal
    </div>

</main>

</body>
</html>
