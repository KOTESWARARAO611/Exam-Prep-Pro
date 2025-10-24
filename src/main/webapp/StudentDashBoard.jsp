<%@ page language="java" import="java.sql.*" import="java.util.ArrayList" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ExamPrep Pro: Student Dashboard</title>

<style>
body {
	font-family: 'Arial', sans-serif;
	margin: 0;
	padding: 0;
	background-color: #f4f7f6;
	color: #333;
	line-height: 1.6;
}
.header {
	background-color: #2c3e50;
	color: #fff;
	padding: 15px 40px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
}
.header .logo {
	font-size: 1.8em;
	font-weight: bold;
	color: #fff;
	text-decoration: none;
}
.main-nav ul {
	list-style: none;
	margin: 0;
	padding: 0;
	display: flex;
}
.main-nav li {
	margin-left: 25px;
}
.main-nav a {
	color: #fff;
	text-decoration: none;
	font-weight: 500;
	transition: color 0.3s ease;
}
.main-nav a:hover, .main-nav a.active {
	color: #3498db;
}
.logout-button {
	background-color: #e74c3c;
	padding: 8px 15px;
	border-radius: 5px;
	font-weight: bold;
	transition: background-color 0.3s ease;
}
.logout-button:hover {
	background-color: #c0392b;
}
.main-content {
	padding: 30px 40px;
	max-width: 1200px;
	margin: 20px auto;
}
.welcome-section {
	background-color: #fff;
	padding: 30px;
	border-radius: 8px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
	margin-bottom: 30px;
	text-align: center;
}
.welcome-section h1 {
	color: #2c3e50;
	margin-bottom: 10px;
	font-size: 2.5em;
}
.welcome-section .user-name {
	color: #3498db;
}
.welcome-section p {
	font-size: 1.1em;
	color: #555;
}
.dashboard-widgets {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
	gap: 25px;
	margin-bottom: 30px;
}
.widget {
	background-color: #fff;
	padding: 25px;
	border-radius: 8px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
	display: flex;
	flex-direction: column;
	justify-content: space-between;
}
.widget h3 {
	color: #34495e;
	margin-top: 0;
	margin-bottom: 15px;
	font-size: 1.5em;
}
.widget p {
	margin-bottom: 10px;
	color: #666;
}
.widget ul {
	list-style: none;
	padding: 0;
	margin: 0;
}
.widget li {
	padding: 8px 0;
	border-bottom: 1px solid #eee;
	display: flex;
	justify-content: space-between;
	align-items: center;
}
.widget li:last-child {
	border-bottom: none;
}
.score-value {
	font-weight: bold;
	color: #27ae60;
}
.view-all-link {
	display: block;
	text-align: right;
	margin-top: 15px;
	color: #3498db;
	text-decoration: none;
	font-weight: bold;
	transition: color 0.3s ease;
}
.view-all-link:hover {
	color: #2980b9;
}
.cta-button {
	display: inline-block;
	padding: 12px 25px;
	border-radius: 5px;
	text-decoration: none;
	font-weight: bold;
	transition: background-color 0.3s ease, transform 0.2s ease;
	text-align: center;
	margin-top: 15px;
}
.cta-button.primary {
	background-color: #3498db;
	color: #fff;
	border: 2px solid #3498db;
}
.cta-button.primary:hover {
	background-color: #2980b9;
	border-color: #2980b9;
	transform: translateY(-2px);
}
.footer {
	background-color: #2c3e50;
	color: #fff;
	text-align: center;
	padding: 20px 40px;
	font-size: 0.9em;
	box-shadow: 0 -2px 5px rgba(0, 0, 0, 0.1);
}
.footer p {
	margin: 5px 0;
}
.footer a {
	color: #3498db;
	text-decoration: none;
	margin: 0 10px;
	transition: color 0.3s ease;
}
.footer a:hover {
	color: #fff;
}
@media ( max-width : 768px) {
	.header {
		flex-direction: column;
		padding: 15px 20px;
	}
	.main-nav ul {
		margin-top: 15px;
		flex-wrap: wrap;
		justify-content: center;
	}
	.main-nav li {
		margin: 5px 10px;
	}
	.main-content {
		padding: 20px;
	}
	.dashboard-widgets {
		grid-template-columns: 1fr;
	}
	.welcome-section h1 {
		font-size: 2em;
	}
}
@media ( max-width : 480px) {
	.header .logo {
		font-size: 1.5em;
	}
	.main-nav a {
		font-size: 0.9em;
	}
	.cta-button {
		padding: 10px 20px;
		font-size: 0.9em;
	}
	.widget h3 {
		font-size: 1.3em;
	}
}
.exam-select {
	width: 100%;
	padding: 8px;
	font-size: 1rem;
	border-radius: 4px;
	border: 1px solid #ccc;
	margin-top: 10px;
}   
.table-wrapper {
	width: 90%;
	max-height: 250px;
	margin: 20px auto;
	overflow-y: auto;
	border: 1px solid #ccc;
	scroll-behavior: auto;
}
table {
	width: 100%;
	border-collapse: collapse;
}
th, td {
	border: 1px solid #999;
	padding: 10px;
	text-align: center;
}
th {
	background-color: #f2f2f2;
	position: sticky;
	top: 0;
	z-index: 1;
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

<header class="header">
	<a href="/dashboard.jsp" class="logo">ExamPrep Pro</a>
	<nav class="main-nav">
		<ul>
			<li><a href="studentlogout" class="logout-button">Logout</a></li>
		</ul>
	</nav>
</header>

<main class="main-content dashboard-content">
	<section class="welcome-section">
		<h1>
			Welcome Back, <span class="user-name"><%= session.getAttribute("username") %></span>!
		</h1>
		<p>Your journey to exam success continues. Here's a quick overview of your progress.</p>
	</section>

	<section class="dashboard-widgets">
		<div class="widget current-test">
			<h3>Upcoming Mock Test</h3>
			<form action="starttest" method="post">
				<label for="idno"><strong>Student idno:</strong></label><br> 
				<input type="text" id="idno" name="idno" class="exam-select" value="<%= session.getAttribute("idno") %>" readonly><br><br> 
				<label for="examDate"><strong>Select Exam Date:</strong></label><br> 
				<input type="date" id="examDate" name="examDate" class="exam-select" required><br>
				<input type="hidden" id="idno" name="username" class="exam-select" value="<%= request.getAttribute("username") %>"><br>
				<h4><span style="color:red" class="user-name">${permission}</span>!</h4>
				<button type="submit" class="cta-button primary">Start Test</button>
			</form>
		</div>

		<div class="widget recent-scores">
			<h3>Recent Scores</h3>
			<%
ArrayList<String> examdate = (ArrayList<String>) session.getAttribute("examdate");
ArrayList<Integer> obtainedmarks = (ArrayList<Integer>) session.getAttribute("obtainedmarks");
ArrayList<Integer> totalmarks = (ArrayList<Integer>) session.getAttribute("totalmarks");
%>
<div class="table-wrapper">
    <table>
        <tr>
            <th>Exam Date</th>
            <th>Obtained Marks</th>
            <th>Total Marks</th>
        </tr>
<%
if (examdate != null && obtainedmarks != null && totalmarks != null) {
	for (int i = examdate.size()-1; i >=0; i--) {
%>
        <tr>
            <td><%= examdate.get(i) %></td>
            <td><%= obtainedmarks.get(i) %></td>
            <td><%= totalmarks.get(i) %></td>
        </tr>
<%
	}
} else {
%>
        <tr><td colspan="3">No exam results found.</td></tr>
<%
}
%>
    </table>
</div>
		</div>
	</section>
</main>

<footer class="footer">
	<p>2025 ExamPrep Pro. All rights reserved.</p>
	<p>
		<a>Privacy Policy</a> | <a>Terms of Service</a> | <a>Contact Us</a>
	</p>
</footer>

</body>
</html>
