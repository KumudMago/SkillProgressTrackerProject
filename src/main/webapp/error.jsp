<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
<title>Error</title>
<style>
body {
    font-family: Arial;
    background: #333;
    color: white;
    text-align: center;
    padding-top: 100px;
}
</style>
</head>
<body>

<h1>⚠️ Something went wrong</h1>

<p>
    <%= exception != null ? exception.getMessage() : "Unexpected error occurred" %>
</p>

<a href="dashboard.jsp" style="color: #00ffcc;">Go Back</a>

</body>
</html>
