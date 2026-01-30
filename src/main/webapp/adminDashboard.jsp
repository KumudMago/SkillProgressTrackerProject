<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.User" %>

<%
    User admin = (User) session.getAttribute("user");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>

    <!-- Bootstrap -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

    <!-- Custom CSS -->
  <style>
   body {
    background-color: #f1d0db;
    font-family: 'Segoe UI', sans-serif;
}

/* Main Card */
.dashboard-card {
    background: #ffffff;
    border-radius: 14px;
    padding: 28px;
    box-shadow: 0 10px 25px rgba(105, 15, 29, 0.25);
}

/* Header */
.admin-header {
    background-color: rgb(105, 15, 29);
    color: white;
    padding: 24px;
    border-radius: 14px;
    margin-bottom: 28px;
    text-align: center;
}

.admin-header h2 {
    font-weight: 700;
}

/* ADMIN Badge */
.admin-badge {
    background: #f1d0db;
    color: rgb(105, 15, 29);
    padding: 5px 14px;
    border-radius: 30px;
    font-size: 13px;
    font-weight: bold;
}

/* Section Title */
h4 {
    color: rgb(105, 15, 29);
    font-weight: 600;
}

/* Table */
table {
    border-radius: 12px;
    overflow: hidden;
}

table thead {
    background-color: rgb(105, 15, 29);
    color: white;
}

table th,
table td {
    vertical-align: middle;
    text-align: center;
    padding: 12px;
}

table tbody tr:hover {
    background-color: #e9b3c9;
    transition: 0.25s ease-in-out;
}

/* Role Badges */
.badge.bg-secondary {
    background-color: #c7557b !important;
}

.badge.bg-warning {
    background-color: #f1d0db !important;
    color: rgb(105, 15, 29) !important;
    font-weight: bold;
}

/* Buttons */
.btn-primary {
    background-color: rgb(105, 15, 29);
    border: none;
}

.btn-primary:hover {
    background-color: #c7557b;
}

.btn-danger {
    background-color: #8b1d2c;
    border: none;
}

.btn-danger:hover {
    background-color: #5f0f19;
}

.btn-sm {
    padding: 6px 14px;
    border-radius: 22px;
    font-size: 13px;
}

/* Logout */
.logout-btn {
    background-color: rgb(105, 15, 29);
    border: none;
    border-radius: 30px;
    padding: 9px 24px;
    color: white;
}

.logout-btn:hover {
    background-color: #c7557b;
}

/* Footer */
footer {
    margin-top: 32px;
    text-align: center;
    color: rgb(105, 15, 29);
    font-size: 14px;
    font-weight: 600;
}

</style>

</head>

<body>

<div class="container mt-4">
    <div class="dashboard-card">

        <div class="admin-header">
            <h2>👑 Admin Dashboard</h2>
            <p>
                Welcome, <strong><%= admin.getName() %></strong>
                <span class="admin-badge">ADMIN</span><br>
                <small><%= admin.getEmail() %></small>
            </p>
        </div>

        <h4 class="mb-3">👥 All Users</h4>

        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
            <%
                List<User> users = (List<User>) request.getAttribute("users");
                if (users != null && !users.isEmpty()) {
                    for (User u : users) {
            %>
                <tr>
                    <td><%= u.getId() %></td>
                    <td><%= u.getName() %></td>
                    <td><%= u.getEmail() %></td>
                    <td>
                        <span class="badge bg-<%= "ADMIN".equalsIgnoreCase(u.getRole()) ? "warning text-dark" : "secondary" %>">
                            <%= u.getRole() %>
                        </span>
                    </td>
                    <td>
                        <a class="btn btn-sm btn-primary" href="viewUserActivities?id=<%= u.getId() %>">📄 View</a>
                        <a class="btn btn-sm btn-danger"
                           href="deleteUser?id=<%= u.getId() %>"
                           onclick="return confirm('Are you sure you want to delete this user?');">
                           🗑 Delete
                        </a>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="5" class="text-center text-muted">No users found</td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>

        <div class="text-end mt-3">
            <a class="btn btn-secondary logout-btn" href="logout">🚪 Logout</a>
        </div>
    </div>

    <footer>
        © 2026 Skill Tracker | Admin Panel
    </footer>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
