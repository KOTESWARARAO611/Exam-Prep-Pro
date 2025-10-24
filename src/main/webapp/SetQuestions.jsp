<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Create Multiple Choice Questions</title>
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #eef2f7, #dfe7f3);
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 20px;
}


.back-btn {
    position: absolute;
    top: 20px;
    left: 20px;
    text-decoration: none;
    background-color: #007bff;
    color: white;
    padding: 8px 14px;
    border-radius: 6px;
    font-size: 14px;
    transition: background-color 0.3s ease;
    cursor: pointer;
}
.back-btn:hover {
    background-color: #0056b3;
}


.container {
    display: flex;
    width: 950px;
    max-width: 95%;
    min-height: 420px; 
    background-color: #ffffff;
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.1);
    overflow: hidden;
    margin-top: 60px;
    gap: 0;
}


.left-side {
    flex: 0.9; 
    background: linear-gradient(180deg, #1a73e8, #00bfa5);
    color: #fff;
    display: flex;
    flex-direction: column;
    justify-content: center;
    padding: 30px 20px;
}

.left-side h2 {
    font-size: 26px;
    margin-bottom: 12px;
}

.left-side p {
    font-size: 14px;
    line-height: 1.5;
    color: #e0f7fa;
}


.right-side {
    flex: 2; 
    padding: 30px 25px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
}

.right-side h3 {
    text-align: center;
    margin-bottom: 20px;
    color: #0a2540;
}

label {
    display: block;
    margin-bottom: 6px;
    font-weight: 600;
    color: #2d3a4a;
}

textarea, input[type="text"] {
    width: 100%;
    padding: 10px;
    margin-bottom: 12px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 15px;
    resize: vertical;
}

textarea#question {
    min-height: 70px;
}

.options-group {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    gap: 10px;
}
.options-group div {
    flex: 1 1 48%;
}


.button-group {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
    margin-top: 10px;
}
button {
    background: linear-gradient(90deg, #1a73e8, #00bfa5);
    color: white;
    padding: 10px 20px;
    border: none;
    border-radius: 6px;
    font-size: 15px;
    cursor: pointer;
    transition: transform 0.2s ease, box-shadow 0.2s ease;
}
button:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 15px rgba(0,0,0,0.15);
}


.status-box h4 {
    text-align: center;
    margin-bottom: 8px;
}
.status-box h4.green { color: green; }
.status-box h4.red { color: red; }


@media (max-width: 900px) {
    .container {
        flex-direction: column;
        min-height: auto;
    }
    .left-side, .right-side {
        padding: 20px;
    }
    .left-side h2 {
        font-size: 22px;
    }
}
</style>
</head>
<body>
<%
    String user = (String) session.getAttribute("mentorname");
    if (user == null) { response.sendRedirect("index.jsp"); }
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setHeader("Expires", "0");
%>

<button class="back-btn" onclick="window.location.href='SetBatchDate.jsp'">🔙 Back</button>

<div class="container">
    
    <div class="left-side">
        <h2>Create Multiple Choice Question</h2>
        <p>Fill in the question and options, then select the correct answer. The status panel shows saved questions and other updates.</p>
    </div>

  
    <div class="right-side">
        <form action="setquestion" method="post">
            <h3>Enter Question Details</h3>
            <label for="question">Question:</label>
            <textarea id="question" name="question" placeholder="Enter your question" required></textarea>

            <div class="options-group">
                <div>
                    <label for="option1">Option A:</label>
                    <textarea id="option1" name="option1" placeholder="Option A" required></textarea>
                </div>
                <div>
                    <label for="option2">Option B:</label>
                    <textarea id="option2" name="option2" placeholder="Option B" required></textarea>
                </div>
                <div>
                    <label for="option3">Option C:</label>
                    <textarea id="option3" name="option3" placeholder="Option C" required></textarea>
                </div>
                <div>
                    <label for="option4">Option D:</label>
                    <textarea id="option4" name="option4" placeholder="Option D" required></textarea>
                </div>
            </div>

            <label for="correctOption">Correct Answer:</label>
            <input type="text" id="correctOption" name="correctOption" placeholder="e.g., A" required>

            <div class="status-box">
                <h4 class="green">${batchdateresult}</h4>
                <h4 class="green"><%= (request.getAttribute("status") != null ? request.getAttribute("status") : "") %></h4>
                <h4 class="red">No of saved questions: <%= (request.getAttribute("noofquestions") != null ? request.getAttribute("noofquestions") : "") %></h4>
            </div>

            <div class="button-group">
                <button type="submit">Save Question</button>
                <button type="reset" onclick="window.location.href='MentorLoginDashBoard.jsp'">Close</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>
