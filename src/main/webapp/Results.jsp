<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Exam Result</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: linear-gradient(135deg, #74ebd5, #9face6);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
        }
        .result-container {
            background: #ffffff;
            border-radius: 20px;
            padding: 30px 35px;
            margin: 40px 0;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
            width: 850px;
            animation: fadeIn 0.6s ease-in-out;
        }
        .header {
            background: linear-gradient(90deg, #0a74da, #3f8efc);
            color: #fff;
            padding: 15px;
            border-radius: 12px;
            text-align: center;
            margin-bottom: 25px;
        }
        .header h2 {
            margin: 0;
            font-size: 26px;
        }
        .question {
            margin-top: 20px;
            padding: 18px;
            background: #f1f3f5;
            border-radius: 12px;
            border-left: 6px solid #0a74da;
            transition: transform 0.2s ease;
        }
        .question:hover {
            transform: scale(1.02);
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            background-color:#8bc34a;
        }
        .question p {
            margin: 6px 0;
            font-size: 15px;
            color: #333;
        }
        .correct {
            color: #28a745;
            font-weight: bold;
        }
        .wrong {
            color: #dc3545;
            font-weight: bold;
        }
        .score-box {
            margin: 20px 0;
            padding: 20px;
            border-radius: 12px;
            background: #eef3ff;
            text-align: center;
            font-size: 18px;
            font-weight: bold;
        }
        .badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 50px;
            font-size: 14px;
            font-weight: 600;
            margin-top: 10px;
        }
        .status-pass {
            background: #28a745;
            color: #fff;
        }
        .status-fail {
            background: #dc3545;
            color: #fff;
        }
        .btn {
            display: inline-block;
            margin: 10px 8px 0 8px;
            padding: 10px 20px;
            font-size: 15px;
            border-radius: 8px;
            text-decoration: none;
            color: #fff;
            background: #0a74da;
            transition: background 0.3s ease;
        }
        .btn:hover {
            background: #084c9e;
        }
        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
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

    int score = (int) request.getAttribute("correctcount");
    int totalQuestions = (int) request.getAttribute("totalQuestions");
    List<Map<String, String>> qaList = (List<Map<String, String>>) request.getAttribute("qaList");
%>

<div class="result-container">
    <div class="header">
        <h2>Exam Result</h2>
        <p>Student ID: <strong><%= user %></strong></p>
    </div>

    <!-- Score + Buttons -->
    <div class="score-box">
        🎯 Total Score: <%= score %> / <%= totalQuestions %><br>
        📊 Percentage: <%= (score * 100) / totalQuestions %> % <br>
        <span class="badge <%= ((score * 100) / totalQuestions >= 40) ? "status-pass" : "status-fail" %>">
            <%= ((score * 100) / totalQuestions >= 40) ? "PASS" : "FAIL" %>
        </span>
    </div>

    <div style="text-align:center;">
        <button class="btn" onclick="window.location.href='StudentDashBoard.jsp'">🏠 Back to Dashboard</button>
        <a href="studentlogout" class="btn" style="background:#dc3545;">🚪 Logout</a>
    </div>

    <!-- Questions -->
    <% if (qaList != null && !qaList.isEmpty()) {
        int qno = 1;
        for (Map<String, String> qa : qaList) {
            String question = qa.get("question");
            String userAnswer = qa.get("userAnswer");
            String correctAnswer = qa.get("correctAnswer");
            boolean isCorrect = userAnswer.equals(correctAnswer);
    %>
        <div class="question">
            <p><strong>Q<%= qno %>:</strong> <%= question %></p>
            <p>Your Answer: <%= userAnswer %></p>
            <p>Correct Answer: <%= correctAnswer %></p>
            <p class="<%= isCorrect ? "correct" : "wrong" %>">
                <%= isCorrect ? "✔ Correct" : "✘ Incorrect" %>
            </p>
        </div>
    <%  qno++; } } else { %>
        <p>No questions found.</p>
    <% } %>
</div>

</body>
</html>
