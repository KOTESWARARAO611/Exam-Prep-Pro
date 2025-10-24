<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setHeader("Expires", "0");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Weekly Test Prep: Ace Your Exams!</title>
<style type="text/css">
body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8fafd; 
            color: #333;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .header {
            background-color: #ffffff;
            padding: 20px 40px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08);
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #e0e0e0;
        }

        .header .logo {
            font-family: 'Montserrat', sans-serif;
            font-size: 1.8em;
            font-weight: 700;
            color: #007bff; 
            text-decoration: none; 
        }


        .main-content {
            flex-grow: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 60px 20px;
            text-align: center;
        }

        .hero-section {
            max-width: 900px;
            background-color: #ffffff;
            padding: 60px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.12);
            position: relative;
            overflow: hidden;
            border: 1px solid #e6e6e6;
        }

        .hero-section::before,
        .hero-section::after {
            content: '';
            position: absolute;
            background: linear-gradient(45deg, rgba(0, 123, 255, 0.08), rgba(40, 167, 69, 0.08));
            border-radius: 50%;
            z-index: 0;
            filter: blur(30px);
        }

        .hero-section::before {
            width: 150px;
            height: 150px;
            top: -50px;
            left: -50px;
        }

        .hero-section::after {
            width: 180px;
            height: 180px;
            bottom: -60px;
            right: -60px;
        }

        .hero-section h1 {
            font-family: 'Montserrat', sans-serif;
            font-size: 3.5em;
            color: #2c3e50;
            margin-bottom: 20px;
            line-height: 1.2;
            position: relative;
            z-index: 1;
            font-weight: 700;
        }

        .hero-section h2 {
            font-size: 1.5em;
            color: #555;
            margin-bottom: 40px;
            font-weight: 400;
            position: relative;
            z-index: 1;
        }

   
        .cta-buttons {
            margin-top: 30px;
            display: flex;
            justify-content: center;
            gap: 25px; 
            position: relative;
            z-index: 1;
        }

        .cta-button {
            display: inline-block;
            padding: 16px 40px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            font-size: 1.3em;
            transition: background-color 0.3s ease, transform 0.2s ease, box-shadow 0.3s ease;
            box-shadow: 0 6px 12px rgba(0,0,0,0.15);
            min-width: 180px; 
            height:15px;
        }

        .cta-button.primary {
            background-color: #007bff; 
            color: white;
            border: 2px solid #007bff;
        }

        .cta-button.primary:hover {
            background-color: #0056b3;
            transform: translateY(-3px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
        }

        .cta-button.secondary {
            background-color: #ffffff;
            color: #007bff;
            border: 2px solid #007bff;
        }

        .cta-button.secondary:hover {
            background-color: #e6f2ff;
            transform: translateY(-3px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
        }

        .hero-section p {
            margin-top: 40px;
            font-size: 1.15em;
            color: #666;
            position: relative;
            z-index: 1;
            line-height: 1.6;
        }


        .features-section {
            text-align: center;
            padding: 80px 20px;
            background-color: #f0f7ff; 
            color: #333;
        }

        .features-section h3 {
            font-family: 'Montserrat', sans-serif;
            font-size: 2.8em;
            margin-bottom: 50px;
            color: #2c3e50;
            font-weight: 700;
        }

        .feature-grid {
            display: flex;
            justify-content: center;
            gap: 35px;
            flex-wrap: wrap;
        }

        .feature-item {
            background-color: #ffffff;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.08);
            width: 300px;
            text-align: left;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: 1px solid #e0e0e0;
        }

        .feature-item:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.15);
        }

        .feature-item .icon {
            font-size: 3em;
            color: #28a745; 
            margin-bottom: 20px;
            display: block; 
        }

        .feature-item h4 {
            font-family: 'Montserrat', sans-serif;
            font-size: 1.6em;
            margin-bottom: 12px;
            color: #007bff;
            font-weight: 600;
        }

        .feature-item p {
            font-size: 1.05em;
            color: #666;
            line-height: 1.7;
        }


        .footer {
            background-color: #2c3e50; 
            color: white;
            padding: 35px 20px;
            text-align: center;
            margin-top: auto;
            font-size: 0.95em;
        }

        .footer a {
            color: #9bd2ff;
            text-decoration: none;
            margin: 0 15px;
            transition: color 0.3s ease;
        }

        .footer a:hover {
            color: #cce5ff;
            text-decoration: underline;
        }

    
        @media (max-width: 992px) {
            .hero-section h1 {
                font-size: 3em;
            }
            .hero-section h2 {
                font-size: 1.4em;
            }
            .cta-button {
                padding: 14px 30px;
                font-size: 1.2em;
                min-width: 160px;
            }
            .features-section h3 {
                font-size: 2.5em;
            }
            .feature-item {
                width: 45%; 
            }
        }

        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                padding: 15px 20px;
            }
            .header .logo {
                margin-bottom: 15px;
            }
            .hero-section {
                padding: 40px 25px;
            }
            .hero-section h1 {
                font-size: 2.5em;
            }
            .hero-section h2 {
                font-size: 1.1em;
            }
            .cta-buttons {
                flex-direction: column;
                gap: 18px;
            }
            .cta-button {
                width: 85%; 
                margin: 0 auto;
            }
            .features-section {
                padding: 60px 20px;
            }
            .features-section h3 {
                font-size: 2.2em;
            }
            .feature-grid {
                flex-direction: column;
                align-items: center;
            }
            .feature-item {
                width: 90%; 
            }
        }
        
       
          .login-container {
      position: relative;
      display: inline-block;
    }


    .dropdown {
      display: none;
      position: absolute;
      top: 100%;
      left: 0;
      background-color: gray;
      padding: 10px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.2);
      border-radius: 5px;
      white-space: nowrap;
    }

    .dropdown a {
      display: inline-block;
      margin: 0 10px;
      text-decoration: none;
      color: white;
      padding: 8px 12px;
      border-radius: 4px;
    }

    .dropdown a:hover {
      background-color: black;
    }

    .login-container:hover .dropdown {
      display: block;
    }</style>

</head>
<body>

	<header class="header">
		<a href="/" class="logo">ExamPrep Pro</a>
	</header>

	<main class="main-content">
		<section class="hero-section">
			<h1>Unlock Your True Potential with Weekly Mock Tests!</h1>
			<h2>Prepare, practice, and excel in your upcoming exams with our
				comprehensive and interactive platform.</h2>

			<div class="cta-buttons">
				<a href="Registration.jsp" class="cta-button primary">Register</a> 
				<div class="login-container">
				<a href="#" class="cta-button secondary">Login </a>
				<div class="dropdown">
					<a href="StudentLogin.jsp">Student Login</a> 
					<a href="MentorLogin.jsp">Mentor Login</a>
				</div>
				</div>
				
			</div>

			<p>Join thousands of students who are already improving their
				scores and boosting their confidence every week!</p>
		</section>
	</main>

	<section class="features-section">
		<h3>Why Choose ExamPrep Pro?</h3>
		<div class="feature-grid">
			<div class="feature-item">
				<div class="icon">📈</div>
				<h4>Personalized Performance Tracking</h4>
				<p>Gain insights into your strengths and weaknesses with
					detailed analytics and progress reports.</p>
			</div>
			<div class="feature-item">
				<div class="icon">⏱️</div>
				<h4>Realistic Exam Simulation</h4>
				<p>Practice under timed conditions to master time management and
					reduce test-day anxiety.</p>
			</div>
			<div class="feature-item">
				<div class="icon">📚</div>
				<h4>Vast Question Bank and Subjects</h4>
				<p>Access a continuously growing library of questions across
					various subjects, tailored to your syllabus.</p>
			</div>
		</div>
	</section>

	<footer class="footer">
		<p>2025 ExamPrep Pro. All rights reserved.</p>
		<p>
			<a href="">Privacy Policy</a> | <a
				href="">Terms of Service</a> 
				| <a href="">Contact
				Us</a>
		</p>
	</footer>

</body>
</html>