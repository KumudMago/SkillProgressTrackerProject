<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Skill" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Activities</title>

    <!-- Bootstrap -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

    <!-- Custom CSS -->
    <style>
    body {
        background-color: #f1d0db;
        font-family: 'Segoe UI', sans-serif;
    }

    .activity-card {
        background: #ffffff;
        border-radius: 14px;
        padding: 25px;
        margin-top: 40px;
        box-shadow: 0 10px 25px rgba(105, 15, 29, 0.25);
    }

    .page-title {
        background-color: rgb(105, 15, 29);
        color: white;
        padding: 18px;
        border-radius: 12px;
        text-align: center;
        margin-bottom: 25px;
        font-weight: 600;
        font-size: 22px;
    }

    table {
        border-radius: 12px;
        overflow: hidden;
    }

    table thead {
        background-color: rgb(105, 15, 29);
        color: white;
    }

    table th, table td {
        text-align: center;
        vertical-align: middle;
        padding: 12px;
    }

    table tbody tr:hover {
        background-color: #e9b3c9;
        transition: 0.25s ease-in-out;
    }

    .progress-badge {
        background-color: #f1d0db;
        color: rgb(105, 15, 29);
        padding: 6px 14px;
        border-radius: 20px;
        font-weight: bold;
        font-size: 14px;
    }

    .back-btn {
        margin-top: 20px;
        border-radius: 30px;
        padding: 8px 22px;
        background-color: rgb(105, 15, 29);
        color: white;
        border: none;
        font-weight: bold;
    }

    .back-btn:hover {
        background-color: #c7557b;
        transform: scale(1.05);
        transition: all 0.3s ease;
    }
</style>

</head>

<body>

<div class="container">
    <div class="activity-card">

        <div class="page-title">
            📊 User Activities
        </div>

        <table class="table table-bordered table-striped">
            <thead>
                <tr>
                    <th>Skill</th>
                    <th>Progress</th>
                </tr>
            </thead>
            <tbody>
            <%
                List<Skill> skills = (List<Skill>) request.getAttribute("skills");
                if (skills != null && !skills.isEmpty()) {
                    for (Skill s : skills) {
            %>
                <tr>
                    <td><%= s.getSkillName() %></td>
                    <td>
                        <span class="progress-badge">
                            <%= s.getProgress() %> %
                        </span>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="2" class="text-center text-muted">
                        No skills added
                    </td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>

        <div class="text-end">
            <a href="adminDashboard" class="btn back-btn">⬅ Back to Dashboard</a>
        </div>

    </div>
</div>

</body>
</html>
