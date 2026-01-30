<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container2">
        <div class="left2">
            <h1>Login Page</h1>
            <form action="login" method="post">
            <input type="email" name="email" id="Email" placeholder="Enter Email">
            <div id="emailerror" class="error"></div>
            <input type="password" name="password" id="Password" placeholder="Password">
            <div id="passerror" class="error"></div>

            <p><a href="forgetPassword.jsp">Forgot your Password?</a></p>
            
            <input type="submit" value="Login" onclick="validate()">
            </form>
        </div>
        <div class="right2">
            <h1>Hello, Friend!</h1>
            <p>Enter your personal details and start journey with us.</p>
                <a href="signup.jsp" class="button">SignUp</a>
        </div>
    </div>

    <script>
        function validate(){

            document.getElementById("emailerror").innerHTML="";
            document.getElementById("passerror").innerHTML="";

            let email=document.getElementById("Email").value;
            let pass=document.getElementById("Password").value;

            if(email==""){
                document.getElementById("emailerror").innerHTML="Enter email";
                return false;
            }
            if(pass==""){
                document.getElementById("passerror").innerHTML="Enter password";
                return false;
            }
            return true;
        }
    </script>
</body>
</html>