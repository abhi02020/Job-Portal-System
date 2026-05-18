<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Application Successful</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <!-- Bootstrap Icons for the success symbol -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        /* Custom styles to center the content vertically */
        .main-content {
            display: flex;
            align-items: center;
            justify-content: center;
            flex-grow: 1; /* Allows this section to fill available space */
        }
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background-color: #f8f9fa; /* A light, neutral background */
        }
    </style>
</head>
<body>

    <jsp:include page="NAVCLIENT.jsp"></jsp:include>

    <div class="container main-content">
        <div class="card shadow-sm text-center p-4 p-md-5" style="max-width: 500px; border: none; border-radius: 15px;">
            <div class="card-body">
                <!-- Large, clear success icon -->
                <i class="bi bi-check-circle-fill text-success display-2 mb-3"></i>
                
                <!-- The required text, styled professionally -->
                <h2 class="card-title h3">Applied Successfully</h2>
                
                <p class="text-muted mt-3">Your application has been sent to the employer. We wish you the best of luck!</p>

                <!-- A clear next step for the user -->
                <div class="mt-4">
                    <a href="SEARCHJOB.jsp" class="btn btn-primary">Find More Jobs</a>
                </div>
            </div>
        </div>
    </div>

</body>
</html>