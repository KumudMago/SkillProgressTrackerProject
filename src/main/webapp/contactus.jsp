<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <style>
  /* contactus.html */
        .container5{
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            background-image: url(images/background4.jpg);
            background-size: 100% 100%;       
            background-position: center; 
            background-repeat: no-repeat; 
            background-attachment: fixed;
            background-color: rgba(255, 250, 230, 0.3);
            background-blend-mode: lighten;
        }
        .box{
            border: 2px solid black;
            margin:50px 130px;
            height: 550px;
            background-image: url(images/background5.jpg);
            background-repeat: no-repeat;
            background-size: cover;
            background-position: center;
        }
        .heading{
            text-align: center;
            font-size: 48px;
        }
        .left5{
            float: left;
            width: 55%;
        }

        #txt1,#txt2,#txt3{
            display: flex;
            align-items: center;   
            gap: 30px; 
            margin-left: 270px;
        }
        #txt4{
            margin-left: 280px;
            margin-right: 10px;
        }
        
.right5 {
    width: 45%;
    float: right;
    margin-top: 10px;
}

.right5 form {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 6px;
}

/* INPUT + TEXTAREA */
.right5 input[type="text"],
.right5 input[type="email"],
.right5 textarea {
    width: 75%;
    padding: 12px 16px;
    font-size: 18px;
    border-radius: 10px;
    border: 1.5px solid #555;
    outline: none;
    transition: all 0.3s ease;
}

/* TEXTAREA FIX */
.right5 textarea {
    height: 40px;
    resize: none;
}

/* FOCUS */
.right5 input:focus,
.right5 textarea:focus {
    border-color: rgb(105, 15, 29);
    box-shadow: 0 0 6px rgba(105, 15, 29, 0.6);
}

/* PLACEHOLDER */
.right5 input::placeholder,
.right5 textarea::placeholder {
    color: #666;
    font-size: 16px;
}

/* ERROR */
.error2 {
    width: 75%;
    font-size: 14px;
    color: #1f1f1f;
    font-weight: 600;
    margin-bottom: 10px;
    text-align: left;
}

/* BUTTON */
.right5 input[type="submit"] {
    width: 40%;
    margin-top: 15px;
    padding: 12px;
    font-size: 18px;
    font-weight: bold;
    border-radius: 12px;
    border: none;
    cursor: pointer;
    background-color: rgb(105, 15, 29);
    color: white;
    transition: all 0.3s ease;
}

.right5 input[type="submit"]:hover {
    background-color: #8b2033;
    transform: scale(1.05);
}

    </style>
</head>
<body>
    <div class="container5">
        <div class="box">
            <h1 class="heading">Contact Us</h1>
        <div class="main5">
            <div class="left5">
                <div id="txt1">
                <img src="images/homelogo.png" alt="" width="40px" height="40px">
                <p>
                    Lorem ipsum dolor sit amet consectetur <br> adipisicing elit.  Non, corrupti.
                </p>
                </div>
                <div id="txt2">
                <img src="images/emaillogo.jpg" alt="" width="40px" height="40px">
                <p>
                    kumudmago@gmail.com
                </p>
                </div>
                <div id="txt3">
                <img src="images/phonelogo.png" alt="" width="40px" height="40px">
                <p>
                    8307330829
                </p>
                </div>

                <div id="txt4">
                <p>
                    If you need help to develop software or have a challenging project that you would like to 
                    outsource use the following information to contact us.
                </p>
                <p>
                    E-mail responses are answered within 24 hours.
                </p>
                </div>
            </div>
            <div class="right5">
            <form action="contact" method="post" onsubmit="return contact()">

    <input type="text" name="fname" id="fname" placeholder="First Name">
    <div class="error2" id="fnameerror1"></div>

    <input type="text" name="lname" id="lname" placeholder="Last Name">
    <div class="error2" id="lnameerror1"></div>

    <input type="email" name="email" id="email" placeholder="Email">
    <div class="error2" id="emailerror1"></div>

    <textarea name="message" id="message" placeholder="Message"></textarea>
    <div class="error2" id="messageerror1"></div>

    <input type="submit" value="SUBMIT">
</form>


            </div>
        </div>
        </div>    
    </div>

    <script>
        function contact(){
            var fname=document.getElementById("fname").value;
            var lname=document.getElementById("lname").value;
            var email=document.getElementById("email").value;
            var message=document.getElementById("message").value;
            var istrue=true;

            if(fname==""){
                document.getElementById("fnameerror1").innerHTML="Enter first name";
                istrue=false;
            }
            if(lname==""){
                document.getElementById("lnameerror1").innerHTML="Enter last name";
                istrue=false;
            }
            if(email==""){
                document.getElementById("emailerror1").innerHTML="Enter email";
                istrue=false;
            }
            if(message==""){
                document.getElementById("messageerror1").innerHTML="Enter message";
                istrue=false;
            }
            return istrue;
        }
    </script>
</body>
</html>