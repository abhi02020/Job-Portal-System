<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:include page="NAVCLIENT.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apply for Job</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 0;
            /* Added flex properties to center the main container */
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .apply {
            width: 400px;
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1);
            text-align: center;
            /* Removed margin: 70px auto; as flexbox now handles centering */
        }

        .apply h2 {
            font-size: 24px; /* Slightly larger for better emphasis */
            font-weight: 700;
            color: #092967;
            margin-bottom: 25px;
            /* Changed to Title Case for a more professional look */
            text-transform: capitalize; 
        }

        .form-control {
            margin-bottom: 15px;
            padding: 12px;
            font-size: 14px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }

        .btn {
            background-color: #092967;
            border: 1px solid #092967;
            color: white;
            padding: 12px;
            font-size: 15px;
            border-radius: 8px;
            width: 100%;
            cursor: pointer;
            transition: background-color 0.3s, color 0.3s;
        }

        /* Corrected the hover effect selector */
        .btn:hover {
            background-color: #ffffff;
            color: #092967;
        }
    </style>
</head>
<body>

    <div class="apply">
        <h2>Apply for the Position</h2>
        <form action="JOBAPPLYSERVE" method="post">
            <input type="text" class="form-control" name="uname"
                placeholder="Enter your Username" required />
            <input type="text" class="form-control" name="jid"
                placeholder="Enter the Job ID" required />
            <input type="submit" class="btn" value="APPLY NOW" />
        </form>
    </div>

</body>
</html>