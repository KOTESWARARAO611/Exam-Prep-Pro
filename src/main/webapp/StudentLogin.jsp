<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String user = (String) session.getAttribute("idno");
if (user != null) {
    response.sendRedirect("StudentDashBoard.jsp");
}
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setHeader("Expires", "0");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Login - Codegnan</title>
    <style>
      
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #eef2f7, #dfe7f3);
            color: #2d3a4a;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .main-container {
            width: 900px;
            max-width: 95%;
            height: 70vh;
            display: flex;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 20px 50px rgba(0,0,0,0.1);
            background: #ffffff;
        }

        .info-section {
            flex: 1;
            padding: 30px 25px;
            background: linear-gradient(180deg, #1a73e8, #00bfa5);
            color: #fff;
            display: flex;
            flex-direction: column;
            justify-content: center;
            gap: 15px;
        }

        .info-section h1 {
            font-size: 32px;
            background: linear-gradient(90deg, #fff, #e0f7fa);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .info-section p {
            font-size: 15px;
            line-height: 1.6;
            color: #e0f7fa;
        }

        .form-section {
            flex: 1;
            padding: 30px 25px;
            background: #ffffff;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-section h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #0a2540;
        }

        .form-group {
            margin-bottom: 16px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            color: #2d3a4a;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            font-size: 14px;
            border: 1px solid #ccd0d5;
            border-radius: 6px;
            transition: 0.3s;
            background-color: #f9faff;
        }

        input[type="text"]:focus,
        input[type="password"]:focus {
            border-color: #1a73e8;
            box-shadow: 0 0 6px rgba(26,115,232,0.3);
            outline: none;
        }

        input[type="submit"] {
            width: 100%;
            background: linear-gradient(90deg, #1a73e8, #00bfa5);
            color: #fff;
            padding: 12px;
            font-size: 15px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            box-shadow: 0 5px 12px rgba(0,0,0,0.1);
        }

        input[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 7px 18px rgba(0,0,0,0.15);
        }

        .show-password {
            display: flex;
            align-items: center;
            margin-top: 6px;
            font-size: 13px;
            color: #2d3a4a;
        }
        .show-password input {
            margin-right: 6px;
            accent-color: #1a73e8;
        }

        p.result-success {
            color: green;
            font-size: 14px;
            margin: 5px 0;
        }

        p.result-error {
            color: red;
            font-size: 14px;
            margin: 5px 0;
        }

        a {
            color: #1a73e8;
            font-size: 14px;
        }

        ::placeholder { color: #a0a5b1; }

        @media (max-width: 900px) {
            .main-container { flex-direction: column; height: auto; }
            .info-section, .form-section { padding: 20px; }
            .info-section h1 { font-size: 28px; }
        }
    </style>
</head>
<body>

<div class="main-container">
    <!-- Left Info -->
    <section class="info-section">
        <h1>Welcome Back</h1>
        <p>
            Enter your Codegnan ID and password to access your exams and results.<br>
            If you don’t have an account, please go back and register.
        </p>
    </section>

    <!-- Right Form -->
    <section class="form-section">
        <h2>Student Login</h2>
        <form action="studentlogin" method="post">
            <div class="form-group">
                <label for="idno">ID No</label>
                <input type="text" placeholder="Enter Codegnan ID card no..." id="idno" name="idno" required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" placeholder="Enter password..." id="password" name="password" required>
                <div class="show-password">
                    <input type="checkbox" id="showPassword" onclick="togglePassword()">
                    <label for="showPassword">Show Password</label>
                </div>
            </div>

            <p class="result-success">${result}</p>
            <p class="result-error">${credentials_result}</p>

            <input type="submit" value="Login"><br><br>
            <center><a href="ForGotPassword.jsp">Forgot Password?</a></center>
        </form>
    </section>
</div>

<script>
    function togglePassword() {
        const passwordField = document.getElementById("password");
        const checkbox = document.getElementById("showPassword");
        passwordField.type = checkbox.checked ? "text" : "password";
    }
</script>

</body>
</html>
