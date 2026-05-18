<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JOB PORTAL- ADMIN</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f4f6f9;
        padding-top: 70px;
        background: url('Images/admin_background_light.jpg') no-repeat center center/cover;
        position: relative;
    }
    
    body::before {
        content: "";
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(255, 255, 255, 0.6); 
        backdrop-filter: blur(8px);
        z-index: -1;
    }

    /* Navbar */
    #main {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 20px; 
        background: #092967; 
        color: white;
        box-shadow: 0px 2px 6px rgba(0,0,0,0.1);
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        z-index: 999;
        box-sizing: border-box; 
    }
    
    #lft h2 {
        margin: 0;
        font-size: 22px;
        font-weight: bold;
    }

    #rgt {
        display: flex;
        align-items: center;
    }

    #rgt a {
        text-decoration: none;
        color: white;
        margin-left: 20px;
        font-weight: 500;
        transition: all 0.3s ease;
        padding: 8px 18px;
        border-radius: 20px;
        border: 1px solid transparent;
        white-space: nowrap; 
    }

    #rgt a:hover {
        background: white;
        color: #092967;
        box-shadow: 0px 2px 8px rgba(0,0,0,0.2);
    }
    
    /* Hero Section */
    .hero {
        text-align: center;
        padding: 60px 20px;
        background: #fff;
        border-bottom: 2px solid #e0e0e0;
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

    /* Admin Actions Section */
    .admin-actions {
        text-align: center;
        padding: 40px 20px;
    }

    .admin-actions h2 {
        font-size: 26px;
        margin-bottom: 30px;
        color: #092967;
    }

    .action-container {
        display: flex;
        justify-content: center;
        gap: 30px;
        flex-wrap: wrap;
    }

    .action-box {
        background: white;
        padding: 30px 25px;
        border-radius: 15px;
        width: 280px;
        text-align: center;
        box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
        transition: all 0.3s ease;
        text-decoration: none;
        color: #333;
    }

    .action-box:hover {
        transform: translateY(-5px);
        box-shadow: 0px 8px 20px rgba(0,0,0,0.15);
    }

    .action-box i {
        font-size: 45px;
        color: #092967;
        margin-bottom: 15px;
    }

    .action-box h3 {
        margin: 0;
        font-size: 20px;
        color: #092967;
    }

    .logout-link {
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 10px 20px;
        border-radius: 25px;
        background: rgba(255, 255, 255, 0.15);
        border: 1px solid rgba(255, 255, 255, 0.3);
    }

    .logout-link:hover {
        background: white;
        color: #092967;
        border-color: #092967;
    }

    .logout-link i {
        font-size: 18px;
        margin-bottom: 0;
    }
    .logout-link span {
        line-height: 1;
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
        <h2>JOB PORTAL - ADMIN</h2>
    </div>
    <div id="rgt">
        <a href="DASHBOARD.jsp" class="logout-link">
            <i class="fa-solid fa-right-from-bracket"></i>
            <span>LOG OUT</span>
        </a>
    </div>
</div>

<div class="hero">
    <h1>Welcome to the Admin Dashboard</h1>
    <p>Manage companies and job postings with a few simple clicks.</p>
    <a href="CompanyReport.jsp">View Company Reports</a>
</div>

<div class="admin-actions">
    <h2>Admin Actions</h2>
    <div class="action-container">
        <a href="ADD_COMPANY.jsp"  class="action-box">
            <i class="fa fa-building"></i>
            <h3>Add Company</h3>
        </a>
        <a href="COMPANYDEL.jsp"  class="action-box">
            <i class="fa fa-trash-can"></i>
            <h3>Delete Company</h3>
        </a>
        <a href="COMPANYUPD.jsp"  class="action-box">
            <i class="fa fa-pen-to-square"></i>
            <h3>Update Company</h3>
        </a>
        <a href="ADD_JOB.jsp"  class="action-box">
            <i class="fa fa-briefcase"></i>
            <h3>Add Job</h3>
        </a>
    </div>
</div>
    <footer>
        <p>Admin Support: <a href="mailto:admin@jobportal.com">admin@jobportal.com</a></p>
        <p>&copy; 2025 Job Portal. All rights reserved.</p>
    </footer>
</body>
</html>