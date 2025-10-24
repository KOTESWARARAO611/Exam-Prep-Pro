<%@ page import="java.util.*, Codegnan.WeeklyTest.BModel.GetQuestions" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    ArrayList<GetQuestions> list = (ArrayList<GetQuestions>) session.getAttribute("list");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Question Paper</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: whitesmoke;
        }


        .navbar {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            background: blue;
            color: white;
            padding: 15px 20px;
            font-size: 18px;
            font-weight: bold;
            box-shadow: 0 2px 5px gray;
            z-index: 1000;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar .timer {
            font-weight: bold;
            margin-right: 100px; 
        }


        .main {
            display: flex;
            margin-top: 80px;
        }

        .questions {
            flex: 3;
            padding: 20px;
        }

        .question-box {
            background: white;
            padding: 20px;
            margin-bottom: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px lightgray;
        }
        .question-box p {
            font-weight: bold;
        }
        pre {
            background-color: gainsboro;
            padding: 10px;
            border-radius: 5px;
            white-space: pre-wrap;
        }
        ul {
            list-style: none;
            padding: 0;
        }
        li {
            margin-bottom: 8px;
        }
        label {
            cursor: pointer;
        }

        .qnav {
            flex: 1;
            position: sticky;
            top: 100px; 
            height: calc(100vh - 100px);
            background: #f1f1f1;
            padding: 15px;
            margin-left: 10px;
            border-radius: 10px;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
            align-items: center;
        }
        .qnav h3 {
            margin-top: 0;
            margin-bottom: 10px;
            text-align: center;
        }
        .qnav-buttons {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
        }
        .qnav button {
            margin: 5px;
            padding: 8px 12px;
            font-size: 14px;
            border: 1px solid #007bff;
            background: white;
            color: #007bff;
            border-radius: 4px;
            cursor: pointer;
        }
        .qnav button.active {
            background: #007bff;
            color: white;
        }

        button.submit-btn {
            padding: 12px 25px;
            background: seagreen;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 20px;
        }
        button.submit-btn:hover {
            background: #2e8b57;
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

<div class="navbar">
    Online Exam Portal - Welcome <%= user %>
    <div class="timer" id="display">00:00:00</div>
</div>

<div class="main">

    <div class="questions">
        <form id="examForm" action="SubmitAnswersServlet" method="post">
            <%
                int i = 0;
                for (GetQuestions q : list) {
                    i++;
            %>
                <div class="question-box" id="q<%= i %>">
                    <p>Q<%= i %>:</p>
                    <pre><%= q.getQue() %></pre>
                    <ul>
                        <li><label><input type="radio" name="q<%= i %>" value="<%= q.getOpt1() %>"> <%= q.getOpt1() %></label></li>
                        <li><label><input type="radio" name="q<%= i %>" value="<%= q.getOpt2() %>"> <%= q.getOpt2() %></label></li>
                        <li><label><input type="radio" name="q<%= i %>" value="<%= q.getOpt3() %>"> <%= q.getOpt3() %></label></li>
                        <li><label><input type="radio" name="q<%= i %>" value="<%= q.getOpt4() %>"> <%= q.getOpt4() %></label></li>
                    </ul>
                    <input type="hidden" name="question<%= i %>" value="<%= q.getQue() %>">
                    <input type="hidden" name="correct<%= i %>" value="<%= q.getCorrectAns() %>">
                </div>
            <% } %>
            <input type="hidden" name="totalQuestions" value="<%= i %>">
            <input type="hidden" name="examdate" value="<%= session.getAttribute("examdt") %>" readonly>
            <input type="hidden" name="idno" value="<%= request.getAttribute("idno") %>" readonly>
        </form>
    </div>

 
    <div class="qnav" id="qnav">
        <h3>Question Navigation</h3>
        <div class="qnav-buttons">
            <%
                for (int j = 1; j <= list.size(); j++) {
            %>
                <button type="button" id="qbtn<%= j %>" onclick="scrollToQuestion(<%= j %>)"><%= j %></button>
            <%
                }
            %>
        </div>
       
        <button type="submit" class="submit-btn" onclick="document.getElementById('examForm').submit();">Submit</button>
    </div>
</div>

<%
    int duration =(int)session.getAttribute("timer"); 
%>

<script>
    // Tab switch tracking
    let switchCount = 0;
    window.onblur = function () {
        switchCount++;
        if (switchCount == 2) alert("Tab switched or browser unfocused. Next time exam auto-submits.");
        if (switchCount > 2) {
            alert("You switched tabs too many times. Auto-submitting...");
            setTimeout(function () { document.getElementById("examForm").submit(); }, 5000);
        }
    };

    // Timer
    let sec = <%= duration %>*60, timer;
    function start() {
        if (!timer) {
            timer = setInterval(() => {
                sec--;
                let h = Math.floor(sec / 3600);
                let m = Math.floor((sec % 3600) / 60);
                let s = sec % 60;
                document.getElementById("display").innerText =
                    (h<10?"0":"")+h + ":" + (m<10?"0":"")+m + ":" + (s<10?"0":"")+s;
                if (sec <= 0) {
                    clearInterval(timer);
                    document.getElementById("examForm").submit();
                }
            }, 1000);
        }
    }
    start();

    // Scroll to question
    function scrollToQuestion(qno) {
        document.getElementById("q"+qno).scrollIntoView({behavior: "smooth", block: "start"});
        for (let i = 1; i <= <%= list.size() %>; i++) {
            document.getElementById("qbtn"+i).classList.remove("active");
        }
        document.getElementById("qbtn"+qno).classList.add("active");
    }
</script>

</body>
</html>
