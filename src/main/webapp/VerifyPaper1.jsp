<%@ page import="java.util.LinkedList" %>
<%@ page import="Codegnan.WeeklyTest.BModel.VerifyPaperModel" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Verify Paper</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #eef2f7;
            margin: 0;
            padding: 0;
        }
     
        .navbar {
        text-align:center;
            background-color: #3498db;
            color: #fff;
            padding: 15px 25px;
            font-size: 20px;
            font-weight: bold;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }
    
        .back-button {
            display: inline-block;
            margin: 15px 25px;
            padding: 8px 16px;
            background-color: #2c3e50;
            color: #fff;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            transition: background-color 0.2s;
        }
        .back-button:hover {
            background-color: #1a252f;
        }

        .container {
            padding: 20px 25px;
        }
        .question-card {
            background-color: #ffffff;
            border-left: 6px solid #3498db;
            border-radius: 10px;
            padding: 20px 25px;
            margin-bottom: 25px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.08);
            transition: transform 0.2s;
        }
        .question-card:hover {
            transform: translateY(-3px);
        }
        .question-number {
            font-weight: 600;
            font-size: 18px;
            color: #34495e;
            margin-bottom: 12px;
        }
        .code-block {
            background-color: #f6f8fa;
            border-radius: 6px;
            padding: 12px;
            font-family: 'Courier New', Courier, monospace;
            white-space: pre-wrap;
            margin-bottom: 15px;
            line-height: 1.5;
            border: 1px solid #d1d5da;
        }
        .options p {
            margin: 6px 0;
        }
        .option-code {
            display: inline-block;
            background-color: #ecf0f1;
            padding: 5px 10px;
            border-radius: 4px;
            font-family: 'Courier New', Courier, monospace;
        }
        .correct {
            display: block;
            margin-top: 12px;
            font-weight: bold;
            color: #27ae60;
        }
        .no-questions {
            text-align: center;
            color: #7f8c8d;
            font-size: 16px;
            margin-top: 50px;
        }
    </style>
</head>
<body>


<div class="navbar">Question Paper Verification</div>

<a href="VerifyPaper.jsp" class="back-button"> Back</a>


<div class="container">
<%
    LinkedList<VerifyPaperModel> questionpaper =
        (LinkedList<VerifyPaperModel>) request.getAttribute("questionpaper");

    if (questionpaper != null && !questionpaper.isEmpty()) {
        for (VerifyPaperModel q : questionpaper) {
%>
            <div class="question-card">
                <div class="question-number">Q<%= q.getQno() %>:</div>
                <div class="code-block"><%= q.getQuestion() %></div>
                <div class="options">
                    <p>1. <span class="option-code"><%= q.getOpt1() %></span></p>
                    <p>2. <span class="option-code"><%= q.getOpt2() %></span></p>
                    <p>3. <span class="option-code"><%= q.getOpt3() %></span></p>
                    <p>4. <span class="option-code"><%= q.getOpt4() %></span></p>
                </div>
                <span class="correct">Correct Answer: <%= q.getCorrectopt() %></span>
            </div>
<%
        }
    } else {
%>
    <div class="no-questions">No questions found for this batch and date.</div>
<%
    }
%>
</div>

</body>
</html>
