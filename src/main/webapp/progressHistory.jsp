<%@ page import="java.util.*, model.ProgressHistory" %>

<%
    List<ProgressHistory> list =
            (List<ProgressHistory>) request.getAttribute("historyList");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Progress History</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
    min-height: 100vh;
    background: linear-gradient(
        135deg,
        rgb(105, 15, 29),
        #c7557b,
        #f1d0db
    );
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.container {
    margin-top: 50px;
    margin-bottom: 50px;
    background: rgba(255,255,255,0.95);
    padding: 30px;
    border-radius: 20px;
    box-shadow: 0 20px 45px rgba(0,0,0,0.25);
}

h3 {
    font-weight: 600;
    color: rgb(105, 15, 29);
}

/* Table */
.table thead th {
    text-align: center;
}

.table tbody td {
    vertical-align: middle;
    text-align: center;
}

/* Progress bar */
.progress {
    height: 25px;
    border-radius: 15px;
}

.progress-bar {
    font-weight: bold;
    background: linear-gradient(
        135deg,
        rgb(105, 15, 29),
        #c7557b
    );
}

/* No history view */
.no-history {
    text-align: center;
    margin-top: 120px;
    color: #fff;
}

.no-history h4 {
    color: #fff;
}

/* Buttons */
.btn-back,
.btn-primary {
    background: rgb(105, 15, 29);
    border: none;
    border-radius: 25px;
    padding: 10px 25px;
    font-weight: 600;
}

.btn-back:hover,
.btn-primary:hover {
    background: #c7557b;
}

.btn-secondary {
    border-radius: 25px;
}

    </style>
</head>
<body>

<% if (list != null && !list.isEmpty()) { %>

<div class="container">
    <h3 class="text-center mb-4"> Your Progress History</h3>

    <div class="table-responsive shadow-sm">
        <table class="table table-striped table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>Date</th>
                    <th>Skill</th>
                    <th>Progress</th>
                    <th>Note</th>
                </tr>
            </thead>
            <tbody>
                <% for (ProgressHistory ph : list) { %>
                    <tr>
                        <td><%= ph.getProgress_date() %></td>
                        <td><%= ph.getSkill().getSkillName() %></td>
                        <td>
                            <div class="progress">
                                <div class="progress-bar bg-success" role="progressbar" 
                                     style="width: <%= ph.getProgressValue() %>%;">
                                    <%= ph.getProgressValue() %>%
                                </div>
                            </div>
                        </td>
                        <td><%= ph.getNotes() != null ? ph.getNotes() : "—" %></td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>

    <div class="text-center">
        <a href="dashboard" class="btn btn-primary btn-back"> Back to Dashboard</a>
    </div>
</div>

<% } else { %>
    <div class="no-history">
        <h4> No progress history found!</h4>
        <a href="dashboard" class="btn btn-secondary mt-3">Go Back to Dashboard</a>
    </div>
<% } %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
