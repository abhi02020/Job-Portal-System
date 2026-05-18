<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JOB PORTAL - CLIENT</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f4f6f9;
    }

    /* Navbar */
    #main {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 40px;
        background: linear-gradient(90deg, #092967, #1e4fa3); 
        color: white;
        box-shadow: 0px 2px 6px rgba(0,0,0,0.1);
    }
    
    /* Replaced "CLIENT MENU" with a logo and brand name */
    #lft {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    #lft a {
        text-decoration: none;
        color: white;
        display: flex;
        align-items: center;
        gap: 12px;
    }

    #lft i {
        font-size: 24px;
    }

    #lft h2 {
        margin: 0;
        font-size: 22px;
        font-weight: bold;
    }

    /* Styles for the new logout button */
    #rgt a {
        text-decoration: none;
        color: white;
        font-weight: 500;
        transition: all 0.3s ease;
        padding: 8px 18px;
        border-radius: 50px;
        border: 1px solid white; /* Gives the button a nice outline */
        display: flex;
        align-items: center;
        gap: 8px; /* Space between icon and text */
    }

    #rgt a:hover {
        background: white;
        color: #d9534f; /* Red color on hover for logout action */
        border: 1px solid #d9534f;
        box-shadow: 0px 2px 8px rgba(0,0,0,0.2);
    }

    /* Hero Section */
    .hero {
        text-align: center;
        padding: 60px 20px;
        background: white;
    }

    .hero h1 {
        font-size: 32px;
        color: #092967;
        margin-bottom: 10px;
    }

    .hero p {
        font-size: 16px;
        color: #555;
        margin-bottom: 25px;
    }

    .hero a {
        text-decoration: none;
        padding: 10px 20px;
        border-radius: 25px;
        background: #092967;
        color: white;
        font-weight: 500;
        transition: all 0.3s ease;
    }

    .hero a:hover {
        background: #1e4fa3;
    }

    /* Resources Section */
   .resources {
        text-align: center;
        padding: 40px 20px;
        background: #ffffff;
    }

    .resources h2 {
        font-size: 26px;
        margin-bottom: 30px;
        color: #092967;
    }

    .resource-container {
        display: flex;
        justify-content: center;
        gap: 30px;
        flex-wrap: wrap;
    }

    .resource-box {
        background: #f4f6f9;
        padding: 25px;
        border-radius: 15px;
        width: 280px;
        text-align: center;
        box-shadow: 0px 2px 8px rgba(0,0,0,0.1);
        transition: all 0.3s ease;
    }

    .resource-box:hover {
        transform: translateY(-5px);
        box-shadow: 0px 4px 15px rgba(0,0,0,0.2);
    }

    .resource-box i {
        font-size: 40px;
        color: #092967;
        margin-bottom: 15px;
    }

    .resource-box h3 {
        margin-bottom: 10px;
        font-size: 20px;
    }

    .resource-box h3 a {
        text-decoration: none;
        color: #333;
        transition: color 0.3s;
    }

    .resource-box h3 a:hover {
        color: #092967;
    }

    .resource-box p {
        font-size: 14px;
        color: #666;
    }
    
    footer {
        background: #092967;
        color: white;
        text-align: center;
        padding: 15px;
        margin-top: 40px;
    }
    
    footer a {
        color: #ffd700;
        text-decoration: none;
    }
    
    footer a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<div id="main">
    <div id="lft">
        <a href="#">
            <i class="fa-solid fa-briefcase"></i>
            <h2>Job Portal</h2>
        </a>
    </div>
    <div id="rgt">
        <a href="DASHBOARD.jsp" class="logout-btn">
            <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>
    </div>
</div>

<div class="hero">
    <h1>Welcome to the Job Portal</h1>
    <p>Apply for jobs, track applications, and explore opportunities easily.</p>
    <a href="SEARCHJOB.jsp">Start Searching Jobs</a>
</div>


<div class="resources">
    <h2>Helpful Resources</h2>
    <div class="resource-container">
        <div class="resource-box">
            <i class="fa fa-briefcase"></i>
            <h3><a href="JOB_APPLY.jsp">How to Apply for a Job</a></h3>
            <p>Step-by-step guide to applying for your dream job on our portal.</p>
        </div>
        <div class="resource-box">
            <i class="fa fa-search"></i>
            <h3><a href="SEARCHJOB.jsp">How to Search for Jobs</a></h3>
            <p>Learn how to explore jobs easily using our advanced search options.</p>
        </div>
        <div class="resource-box">
            <i class="fa fa-tasks"></i>
            <h3><a href="SEARCH_APPLICATION.jsp">Track Your Applications</a></h3>
            <p>Stay updated with the real-time status of your job applications.</p>
        </div>
    </div>
</div>

    <footer>
        <p>Need Help? <a href="mailto:support@jobportal.com">Contact Support</a></p>
        <p>&copy; 2025 Job Portal. All rights reserved.</p>
    </footer>

</body>
</html>