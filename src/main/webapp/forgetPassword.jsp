<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Inter', sans-serif;
}

body{
    min-height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    background:linear-gradient(
        135deg,
        rgb(105, 15, 29),
        #c7557b,
        #f1d0db
    );
}

/* Card */
.forgot-card{
    width:380px;
    background:#fff;
    padding:35px;
    border-radius:22px;
    box-shadow:0 25px 50px rgba(0,0,0,0.25);
    text-align:center;
}

.forgot-card h2{
    color:rgb(105, 15, 29);
    margin-bottom:20px;
}

/* Form */
label{
    display:block;
    font-size:14px;
    font-weight:600;
    color:#555;
    margin-bottom:8px;
    text-align:left;
}

input{
    width:100%;
    padding:12px;
    border-radius:14px;
    border:1px solid #ccc;
    margin-bottom:20px;
    font-size:14px;
}

input:focus{
    outline:none;
    border-color:rgb(105, 15, 29);
}

/* Button */
button{
    width:100%;
    padding:12px;
    border-radius:30px;
    border:none;
    background:rgb(105, 15, 29);
    color:white;
    font-size:15px;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    background:#c7557b;
    transform:scale(1.05);
}
</style>
</head>
<body>
<h2>Forgot Password</h2>
<form action="ForgotPasswordServlet" method="post">
    <label>Enter your registered email:</label>
    <input type="email" name="email" required>
    <button type="submit">Send Reset Link</button>
</form>

</body>
</html>