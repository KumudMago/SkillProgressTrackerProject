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
    <div class="container3">
        <div class="left3">
            <h1>Welcome back!</h1>
            <p>To keep connected with us please login with your personal information.</p>
            <a href="login.jsp" class="button">LOGIN</a>
        </div>
        <div class="right3">
    <h1>Create Account</h1>

    <% if (request.getAttribute("msg") != null) { %>
        <p style="color:red;"><%= request.getAttribute("msg") %></p>
    <% } %>

    <% if (request.getAttribute("error") != null) { %>
        <p style="color:red;"><%= request.getAttribute("error") %></p>
    <% } %>

    <form action="signup" method="post">

    <input type="text" name="name" id="Text" placeholder="Name">
    <div id="texterror" class="error1"></div>

    <input type="email" name="email" id="Email" placeholder="Enter Email">
    <div id="Emailerror1" class="error1"></div>

    <input type="password" name="password" id="Password" placeholder="Password">
    <div id="passerror" class="error1"></div>

    <input type="submit" value="SIGN UP" onclick="return validatesignup() && password();">
</form>
        </div>
    </div>

    <script>
        function validatesignup(){

            document.getElementById("texterror").innerHTML="";
            document.getElementById("Emailerror1").innerHTML="";

            let text=document.getElementById("Text").value;
            let email=document.getElementById("Email").value;
            let isValid=true;

            if(text==""){
                document.getElementById("texterror").innerHTML="Enter name";
                isValid=false;
            }
            if(email==""){
                document.getElementById("Emailerror1").innerHTML="Enter email";
                isValid=false;
            }
            return isValid;
        }

        function password(){

            let password=document.getElementById("Password").value;
            const strongPattern = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%?&#])[A-Za-z\d@$!%?&#]{8,}$/;

            if(!strongPattern.test(password)){
                document.getElementById("passerror").innerHTML="Enter 8 digit strong password";
                return false;
            }
            else {
                document.getElementById("passerror").innerHTML = "";
                return true;
            }
        }
    </script>
    
</body>
</html>