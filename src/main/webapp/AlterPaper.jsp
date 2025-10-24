<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Alter Paper</title>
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


.back-button {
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
}
.back-button:hover {
    background-color: #0056b3;
}


.main-container {
    display: flex;
    width: 900px;
    max-width: 95%;
    min-height: 400px;
    background-color: #ffffff;
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.1);
    overflow: hidden;
    margin-top: 60px;
}

.left-section {
    flex: 1;
    background: linear-gradient(180deg, #1a73e8, #00bfa5);
    color: #fff;
    display: flex;
    flex-direction: column;
    justify-content: center;
    padding: 40px 30px;
    gap: 15px;
}

.left-section h2 {
    font-size: 28px;
    color: #fff;
}

.left-section p {
    font-size: 16px;
    line-height: 1.6;
    color: #e0f7fa;
}


.right-section {
    flex: 1;
    padding: 40px 30px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.right-section h2 {
    text-align: center;
    margin-bottom: 25px;
    color: #0a2540;
}

label {
    display: block;
    margin-bottom: 6px;
    font-weight: 600;
    color: #2d3a4a;
}

select, input[type="date"], input[type="number"], input[type="submit"] {
    width: 100%;
    padding: 12px;
    margin-bottom: 20px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 15px;
}

input[type="submit"] {
    background: linear-gradient(90deg, #1a73e8, #00bfa5);
    color: #fff;
    font-weight: bold;
    border: none;
    cursor: pointer;
    transition: transform 0.2s ease, box-shadow 0.2s ease;
    box-shadow: 0 5px 12px rgba(0,0,0,0.1);
}
input[type="submit"]:hover {
    transform: translateY(-2px);
    box-shadow: 0 7px 18px rgba(0,0,0,0.15);
}


.message {
    color: red;
    font-weight: bold;
    text-align: center;
    margin-bottom: 15px;
}
.update {
    color: green;
    font-weight: bold;
    text-align: center;
    margin-bottom: 15px;
}


@media (max-width: 900px) {
    .main-container {
        flex-direction: column;
    }

    .left-section, .right-section {
        padding: 20px;
    }

    .left-section h2 {
        font-size: 24px;
    }
}
</style>
</head>
<body>
<%
String user = (String) session.getAttribute("mentorname");
if (user == null) {
    response.sendRedirect("index.jsp");
}
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setHeader("Expires", "0");

String res = (String) request.getAttribute("res");
String update = (String) request.getAttribute("update");
%>

<a href="MentorLoginDashBoard.jsp" class="back-button">🔙 Back</a>

<div class="main-container">
    
    <div class="left-section">
        <h2>Alter Paper</h2>
        <p>Select batch, date, and question number to edit or update paper content.</p>
    </div>

   
    <div class="right-section">
        <h2>Select Batch & Date</h2>
        <form action="alterpaper" method="post">
            <label for="batch">Select Batch:</label>
            <select name="batch" id="batch" required>
                <option value="">Choose Batch</option>
                <option value="jfs_20">jfs_20</option>
                <option value="jfs_22">jfs_22</option>
                <option value="jfs_24">jfs_24</option>
                <option value="jfs_26">jfs_26</option>
                <option value="jfs_28">jfs_28</option>
            </select>

            <label for="examDate">Select Date:</label>
            <input type="date" name="examDate" id="examDate" required>

            <label for="qno">Question Number:</label>
            <input type="number" name="qno" id="qno" required>

            <% if (res != null) { %>
                <div class="message"><%= res %></div>
            <% } %>
            <% if (update != null) { %>
                <div class="update"><%= update %></div>
            <% } %>

            <input type="submit" value="Next..">
        </form>
    </div>
</div>
</body>
</html>
