<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ExamPrep Pro: Mentor Dashboard</title>
<style type="text/css">
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f4f7f6; 
        color: #333;
        line-height: 1.6;
    }
    .dashboard-layout-wrapper {
        display: flex; 
        min-height: 100vh; 
        background-color: #f4f7f6;
    }
    .header {
        background-color: #4CAF50;
        color: white;
        padding: 15px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        width: 100%; 
        box-sizing: border-box; 
        position: fixed;
        top: 0;
        left: 0;
        z-index: 1000; 
    }
    .header .logo {
        font-size: 1.8em;
        font-weight: bold;
        color: white;
        text-decoration: none;
    }
    .main-nav ul {
        list-style: none;
        margin: 0;
        padding: 0;
        display: flex;
    }
    .main-nav ul li {
        margin-left: 20px;
    }
    .main-nav ul li a {
        color: white;
        text-decoration: none;
        font-weight: bold;
        padding: 8px 15px;
        border-radius: 5px;
        transition: background-color 0.3s ease;
    }
    .main-nav ul li a:hover {
        background-color: rgba(255, 255, 255, 0.2);
    }
    .logout-button {
        background-color: #f44336; 
        padding: 8px 15px;
        border-radius: 5px;
    }
    .logout-button:hover {
        background-color: #d32f2f;
    }
    .sidebar {
        width: 250px;
        background-color: #34495e; 
        color: white;
        padding-top: 90px;
        box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
        position: fixed; 
        height: 100%;
        top: 0;
        left: 0;
        z-index: 900;
        overflow-y: auto; 
    }
    .sidebar-nav ul {
        list-style: none;
        padding: 0;
        margin: 0;
    }
    .sidebar-nav ul li {
        margin-bottom: 5px;
    }
    .sidebar-nav ul li a {
        display: block;
        padding: 15px 20px;
        color: white;
        text-decoration: none;
        font-weight: bold;
        transition: background-color 0.3s ease, color 0.3s ease;
        border-left: 5px solid transparent; 
    }
    .sidebar-nav ul li a:hover {
        background-color: #4CAF50; 
        border-left-color: #e0e0e0;
    }
    .sidebar-nav ul li a.active {
        background-color: #4CAF50;
        border-left-color: #ffffff;
        color: white;
    }
    .content-area {
        flex-grow: 1;
        margin-left: 250px;
        padding: 90px 30px 30px 30px;
        box-sizing: border-box;
    }
    .welcome-section {
        background-color: #ffffff;
        padding: 30px;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        text-align: center;
        margin-bottom: 40px;
        border-bottom: 1px solid #eee;
    }
    .welcome-section h1 {
        font-size: 2.5em;
        color: #4CAF50;
        margin-bottom: 10px;
    }
    .welcome-section .user-name {
        color: #2e7d32;
        font-weight: bold;
    }
    .welcome-section p {
        font-size: 1.1em;
        color: #666;
    }
    .action-cards-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 30px;
    }
    .action-card {
        background-color: #ffffff;
        border: 1px solid #ddd;
        border-radius: 8px;
        padding: 25px;
        box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        text-align: center;
    }
    .action-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    }
    .action-card h3 {
        color: #4CAF50;
        font-size: 1.5em;
        margin-top: 0;
        margin-bottom: 20px;
        border-bottom: 2px solid #e0e0e0;
        padding-bottom: 10px;
    }
    .action-card ul {
        list-style: none;
        padding: 0;
        margin: 0;
    }
    .action-card ul li {
        margin-bottom: 15px;
        display: flex;
        flex-direction: column;
        align-items: center;
    }
    .action-card ul li:last-child {
        margin-bottom: 0;
    }
    .cta-button {
        display: inline-block;
        padding: 12px 20px;
        border-radius: 5px;
        text-decoration: none;
        font-weight: bold;
        text-align: center;
        transition: background-color 0.3s ease, color 0.3s ease;
        width: calc(100% - 20px);
        max-width: 250px;
        box-sizing: border-box;
        margin-bottom: 10px;
    }
    .cta-button.blue {
        background-color: #007bff;
        color: white;
    }
    .cta-button.blue:hover {
        background-color: #0056b3;
    }
    .cta-button.green {
        background-color: #28a745;
        color: white;
    }
    .cta-button.green:hover {
        background-color: #218838;
    }
    .cta-button.orange {
        background-color: #ffc107;
        color: #333;
    }
    .cta-button.orange:hover {
        background-color: #e0a800;
    }
    .view-all-link {
        display: block;
        margin-top: 15px;
        color: #4CAF50;
        text-decoration: none;
        font-weight: bold;
        transition: color 0.3s ease;
    }
    .view-all-link:hover {
        color: #2e7d32;
        text-decoration: underline;
    }
    .footer {
        background-color: #333;
        color: white;
        text-align: center;
        padding: 20px;
        margin-top: 40px;
        font-size: 0.9em;
        width: 100%;
        box-sizing: border-box;
    }
    .footer a {
        color: #4CAF50;
        text-decoration: none;
        margin: 0 10px;
    }
    .footer a:hover {
        text-decoration: underline;
    }
    @media (max-width: 992px) {
        .sidebar {
            width: 200px;
        }
        .content-area {
            margin-left: 200px;
        }
    }
    @media (max-width: 768px) {
        .dashboard-layout-wrapper {
            flex-direction: column;
        }
        .header {
            position: static;
            flex-direction: column;
            padding: 10px 15px;
        }
        .main-nav ul {
            margin-top: 10px;
            justify-content: center;
            flex-wrap: wrap;
        }
        .main-nav ul li {
            margin: 5px 10px;
        }
        .sidebar {
            position: static;
            width: 100%;
            height: auto;
            padding-top: 0;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            order: -1;
        }
        .sidebar-nav ul {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            padding: 10px 0;
        }
        .sidebar-nav ul li {
            margin-bottom: 0;
        }
        .sidebar-nav ul li a {
            border-left: none;
            border-bottom: 3px solid transparent;
            padding: 10px 15px;
        }
        .sidebar-nav ul li a.active {
            border-bottom-color: #ffffff;
            border-left: none;
        }
        .content-area {
            margin-left: 0;
            padding: 20px 15px;
            order: 0;
        }
        .action-cards-grid {
            grid-template-columns: 1fr;
        }
        .footer {
            margin-top: 20px;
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
%>
<header class="header">
	<a href="/mentordashboard.jsp" class="logo">ExamPrep Pro</a>
	<nav class="main-nav">
		<ul>
			<li><a href="mentorlogout" class="logout-button">Logout</a></li>
		</ul>
	</nav>
</header>
<div class="dashboard-layout-wrapper">
	<aside class="sidebar">
		<nav class="sidebar-nav">
			<ul>
				<li><a href="#exam-management" class="active">Exam Management</a></li>
				<li><a href="#student-overview">Student Overview</a></li>
				<li><a href="#content-management">Content Management</a></li>
			</ul>
		</nav>
	</aside>
	<main class="content-area">
		<section class="welcome-section">
			<h1>
				Welcome Back, <span class="user-name"><%=session.getAttribute("mentorname") %></span>!
			</h1>
			<p>Manage exams, students, and content effectively.</p>
		</section>
		<section class="action-cards-grid">
			<div class="action-card" id="exam-management">
				<h3>Exam Management</h3>
				<ul>
					<li><a href="SetBatchDate.jsp" class="cta-button blue">Set Exam Questions</a></li>
					<li><a href="GivePermission.jsp" class="cta-button blue">Manage Exam Permissions</a></li>
				</ul>
			</div>
			<div class="action-card" id="student-overview">
				<h3>Student Overview</h3>
				<ul>
					<li><a href="PerfomenceReport.jsp" class="cta-button green">Performance Reports</a></li>
					<li><a href="TopStudents.jsp" class="cta-button green">See Top Students</a></li>
				</ul>
			</div>
			<div class="action-card" id="content-management">
				<h3>Paper Management</h3>
				<ul>
					<li><a href="VerifyPaper.jsp" class="cta-button orange">Verify Paper</a></li>
					<li><a href="AlterPaper.jsp" class="cta-button orange">Alter Paper</a></li>
				</ul>
			</div>
		</section>
	</main>
</div>
<footer class="footer">
	<p>2025 ExamPrep Pro. All rights reserved.</p>
	<p>
		<a>Privacy Policy</a> | <a>Terms of Service</a> | <a>Contact Us</a>
	</p>
</footer>
<script>
    window.onload = function() {
        fetch("clearbatchdate",{ method: "POST" }); 
    }
</script>
</body>
</html>
