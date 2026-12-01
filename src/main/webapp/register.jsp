
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Alumni Connect | Register</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #dbeafe, #f8fafc);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: Arial, sans-serif;
        }

        .register-card {
            width: 100%;
            max-width: 430px;
            border: none;
            border-radius: 16px;
        }

        .brand {
            color: #2563eb;
            font-weight: bold;
        }

        .form-control {
            padding: 12px;
            border-radius: 8px;
        }

        .btn-primary {
            background: #2563eb;
            border: none;
            padding: 12px;
            border-radius: 8px;
        }

        .btn-primary:hover {
            background: #1d4ed8;
        }
    </style>
</head>

<body>

<div class="card register-card shadow-lg p-4">

    <h2 class="text-center brand">Alumni Connect</h2>
    <p class="text-center text-muted">Connect. Network. Grow.</p>

    <h4 class="text-center mb-4">Create Account</h4>

    <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form action="register" method="post">

        <div class="mb-3">
            <label class="form-label">Full Name</label>
            <input type="text" name="name"
                   class="form-control"
                   placeholder="Enter your full name" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Email Address</label>
            <input type="email" name="email"
                   class="form-control"
                   placeholder="Enter your email" required>
        </div>

        <div class="mb-4">
            <label class="form-label">Password</label>
            <input type="password" name="password"
                   class="form-control"
                   placeholder="Create a password"
                   minlength="6" required>
        </div>

        <button type="submit" class="btn btn-primary w-100">
            Create Account
        </button>

    </form>

    <p class="text-center mt-4 mb-0">
        Already registered?
        <a href="login.jsp" class="text-primary">Login here</a>
    </p>

</div>

</body>
</html>
