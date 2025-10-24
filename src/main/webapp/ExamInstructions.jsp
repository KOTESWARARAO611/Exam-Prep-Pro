<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Exam Instructions</title>
    <style>
       
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f7f9;
            color: #333;
        }


        .header {
            background: linear-gradient(90deg, #1a237e, #3949ab);
            color: #fff;
            padding: 20px 40px;
            text-align: center;
            font-size: 24px;
            font-weight: 600;
            position: relative;
            box-shadow: 0 3px 6px rgba(0,0,0,0.1);
        }
        .back-btn {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            background: #37474f;
            color: #fff;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 500;
            transition: background 0.3s ease;
        }
        .back-btn:hover {
            background: #1a237e;
        }


        .container {
            max-width: 800px;
            margin: 50px auto;
            background: #fff;
            border-radius: 12px;
            padding: 40px 50px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }
        h2 {
            font-size: 24px;
            color: #1a237e;
            margin-bottom: 20px;
            border-bottom: 2px solid #e0e0e0;
            padding-bottom: 10px;
        }

        ul {
            list-style: inside disc;
            line-height: 1.8;
            color: #555;
            margin-bottom: 30px;
        }

   
        .highlight-box {
            background: #e3f2fd;
            border-left: 5px solid #1e88e5;
            padding: 20px;
            border-radius: 8px;
            font-size: 15px;
            color: #0d47a1;
            margin-bottom: 30px;
        }


        .agreement {
            font-size: 15px;
            color: #424242;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .agreement input[type="checkbox"] {
            transform: scale(1.2);
        }
        .start-btn {
            margin-top: 35px;
            width: 100%;
            background: linear-gradient(90deg, #43a047, #2e7d32);
            color: #fff;
            font-size: 16px;
            font-weight: 600;
            padding: 14px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: background 0.3s ease, transform 0.2s ease;
        }
        .start-btn:hover {
            background: linear-gradient(90deg, #2e7d32, #1b5e20);
            transform: translateY(-2px);
        }


        .user-name {
            color: #d32f2f;
            font-weight: bold;
        }
    </style>
</head>
<body>

<%
    String user = (String) session.getAttribute("idno");
    if (user == null) {
        response.sendRedirect("index.jsp");
    }
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setHeader("Expires", "0");
%>

<div class="header">
    <form action="StudentDashBoard.jsp" method="post" style="display:inline;">
        <button type="submit" class="back-btn">← Back</button>
    </form>
    Online Exam Portal
</div>

<div class="container">
    <h2>Important Instructions</h2>
    <ul>
        <li>Total exam duration: <strong><%= session.getAttribute("timer") %> minutes</strong>.</li>
        <li>Each question carries equal marks. No negative marking.</li>
        <li>You can attempt each question only once. Navigation is one-way.</li>
        <li>Do not close, reload, or switch tabs during the exam.</li>
        <li>After two tab switches, your exam will be auto-submitted.</li>
        <li>Use a laptop or desktop with a stable internet connection.</li>
        <li>The exam will auto-submit once the timer ends.</li>
    </ul>

    <div class="highlight-box">
        ✅ Ensure your environment is quiet and distraction-free before beginning.
    </div>

    <form action="starttestexamdate" method="post">
        <div class="agreement">
            <input type="checkbox" name="agree" required>
            <label>I have read and agree to follow the above instructions.</label>
            <input type="hidden" name="examdate" value="<%= session.getAttribute("examdt") %>">
            <input type="hidden" name="batchno" value="<%= session.getAttribute("batchno") %>">
            <input type="hidden" name="timer" value="<%= session.getAttribute("timer") %>">
        </div>
        <h4>
            <span class="user-name">${noquestion}</span>!
        </h4>
        <button type="submit" class="start-btn">Start Exam</button>
    </form>
</div>

</body>
</html>
