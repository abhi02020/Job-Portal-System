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
        position: relative;
    }
    body::before {
        content: "";
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0,0,0,0.3);
        backdrop-filter: blur(8px);
        z-index: -1;
    }

    #main {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 40px;
        background: #092967;
        color: white;
        box-shadow: 0px 2px 6px rgba(0, 0, 0, 0.1);
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        z-index: 999;
    }

    #lft {
        display: flex;
        align-items: center;
        gap: 10px;
    }

    #lft h2 {
        margin: 0;
        font-size: 22px;
        font-weight: bold;
    }

    #lft a {
        text-decoration: none;
        color: white;
        display: flex;
        align-items: center;
        gap: 10px;
    }
    
    #lft a:hover .home-icon {
        color: #ddd;
    }

    .home-icon {
        font-size: 24px;
        color: white;
        transition: color 0.3s ease;
    }

    #rgt a {
        text-decoration: none;
        color: white;
        margin-left: 20px;
        font-weight: 500;
        transition: all 0.3s ease;
        padding: 8px 15px;
        border-radius: 20px;
    }

    #rgt a:hover {
        background: white;
        color: #092967;
        box-shadow: 0px 2px 6px rgba(0, 0, 0, 0.2);
    }
</style>
</head>
<body>
    <div id="main">
        <div id="lft">
        <a href="ADMIN.jsp">
            <i class="fas fa-home"></i> Home
        </a>
    </div>

        <div id="rgt">
            <a href="ADD_COMPANY.jsp" target="_blank">ADD COMPANY</a>
            <a href="COMPANYDEL.jsp" target="_blank">DELETE COMPANY</a>
            <a href="COMPANYUPD.jsp" target="_blank">UPDATE COMPANY</a>
            <a href="CompanyReport.jsp">COMPANY</a>
            <a href="ADD_JOB.jsp" target="_blank">JOB</a>
        </div>
    </div>
</body>
</html>