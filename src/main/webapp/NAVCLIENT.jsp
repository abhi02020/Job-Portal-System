<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JOB PORTAL-CLIENT</title>
<style>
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

body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f4f6f9;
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

#lft {
    display: flex;
    align-items: center;
    gap: 10px;
}

#lft a {
    text-decoration: none;
    color: white;
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 18px;
    font-weight: 600;
    padding: 8px 15px;
    border-radius: 20px;
    background: transparent;
    transition: all 0.3s ease;
}

#lft a:hover {
    background: white;
    color: #092967;
    box-shadow: 0px 2px 6px rgba(0, 0, 0, 0.2);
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

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

</head>
<body>
<div id="main">
    <div id="lft">
        <a href="CLIENT.jsp">
            <i class="fas fa-home"></i> Home
        </a>
    </div>
    
    <div id="rgt">
        <a href="JOB_APPLY.jsp" target="_blank">JOB APPLY</a>
        <a href="SEARCHJOB.jsp" target="_blank">SEARCH JOB</a>
        <a href="SEARCH_APPLICATION.jsp" target="_blank">SEARCH APPLICATION</a>
    </div>
</div>
</body>
</html>
