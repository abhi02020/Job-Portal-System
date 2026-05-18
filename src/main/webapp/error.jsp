<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Error</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <style>
        /* A simple style to center the content vertically and provide a background color */
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            background-color: #f8f9fa; /* A light grey background */
        }
        .error-card {
            max-width: 500px;
            width: 100%;
            border-radius: 15px; /* Softer corners */
            border: none;
        }
    </style>
</head>
<body>

    <div class="card shadow-lg error-card">
        <div class="card-body p-5">
            <h3 class="card-title text-center text-danger mb-4">Login Failed</h3>
            <div class="alert alert-danger" role="alert">
                <h4 class="alert-heading">🚫 Invalid Credentials</h4>
                <p>The username or password you entered is incorrect. Please check your details and try again.</p>
            </div>
            <div class="d-grid gap-2 mt-4">
                 <a href="LOGIN.jsp" class="btn btn-primary btn-lg">Try Again</a>
            </div>
        </div>
    </div>

</body>
</html>