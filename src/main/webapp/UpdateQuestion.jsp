<%@ page import="java.util.ArrayList" %>
<%@ page import="Codegnan.WeeklyTest.BModel.SetQuestionsModel" %>

<%
    ArrayList<SetQuestionsModel> aq = (ArrayList<SetQuestionsModel>) request.getAttribute("q");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Alter Multiple Choice Question</title>
<style>
* { margin: 0; padding: 0; box-sizing: border-box; }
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
.left-side h2 { font-size: 26px; margin-bottom: 12px; }
.left-side p { font-size: 14px; line-height: 1.5; color: #e0f7fa; }


.right-side {
    flex: 2;
    padding: 30px 25px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
}
.right-side h3 { text-align: center; margin-bottom: 20px; color: #0a2540; }

label { display: block; margin-bottom: 6px; font-weight: 600; color: #2d3a4a; }
textarea, input[type="text"] {
    width: 100%; padding: 10px; margin-bottom: 12px;
    border: 1px solid #ccc; border-radius: 6px; font-size: 15px; resize: vertical;
}
textarea#question { min-height: 70px; }

.options-group {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    gap: 10px;
}
.options-group div { flex: 1 1 48%; }


.button-group { display: flex; justify-content: flex-end; gap: 10px; margin-top: 10px; }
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
button:hover { transform: translateY(-2px); box-shadow: 0 6px 15px rgba(0,0,0,0.15); }


.status-box h4 { text-align: center; margin-bottom: 8px; }
.status-box h4.green { color: green; }
.status-box h4.red { color: red; }


@media (max-width: 900px) {
    .container { flex-direction: column; min-height: auto; }
    .left-side, .right-side { padding: 20px; }
    .left-side h2 { font-size: 22px; }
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

<button class="back-btn" onclick="window.location.href='SetBatchDate.jsp'">Back</button>

<div class="container">
    <!-- Left Section -->
    <div class="left-side">
        <h2>Alter Multiple Choice Question</h2>
        <p>Edit the question and options, then update the correct answer. Status messages show saved questions and updates.</p>
    </div>

    <!-- Right Section -->
    <div class="right-side">
        <form action="updatepaper" method="post">
            <h3>Enter Question Details</h3>

            <%
                if (aq != null && !aq.isEmpty()) {
                    for (SetQuestionsModel q : aq) {
            %>
            <label for="question">Question:</label>
            <textarea id="question" name="question" required><%= q.getQuestion().replaceAll("\r\n|\r|\n","\n") %></textarea>

            <div class="options-group">
                <div>
                    <label>Option 1:</label>
                    <textarea name="opt1" required><%= q.getOpt1().replaceAll("\r\n|\r|\n","\n") %></textarea>
                </div>
                <div>
                    <label>Option 2:</label>
                    <textarea name="opt2" required><%= q.getOpt2().replaceAll("\r\n|\r|\n","\n") %></textarea>
                </div>
                <div>
                    <label>Option 3:</label>
                    <textarea name="opt3" required><%= q.getOpt3().replaceAll("\r\n|\r|\n","\n") %></textarea>
                </div>
                <div>
                    <label>Option 4:</label>
                    <textarea name="opt4" required><%= q.getOpt4().replaceAll("\r\n|\r|\n","\n") %></textarea>
                </div>
            </div>

            <label>Correct Answer:</label>
            <input type="text" name="correctanswer" value="<%= q.getCorrectanswer() %>" required>

            <%
                    }
                } else {
            %>
            <div class="status-box"><h4 class="red">No question data found!</h4></div>
            <%
                }
            %>

            <input type="hidden" name="batch" value="<%= request.getAttribute("batch") %>"/>
            <input type="hidden" name="date" value="<%= request.getAttribute("date") %>"/>
            <input type="hidden" name="qno" value="<%= request.getAttribute("qno") %>"/>

            <div class="status-box">
                <h4 class="green"><%= (request.getAttribute("status") != null ? request.getAttribute("status") : "") %></h4>
            </div>

            <div class="button-group">
                <button type="submit">Update Question</button>
                <button type="reset" onclick="window.location.href='MentorLoginDashBoard.jsp'">Close</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>
