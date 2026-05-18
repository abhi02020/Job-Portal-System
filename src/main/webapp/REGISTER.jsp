<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Job Portal - Registration</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background-color: #EEEFEA;
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
}

.register-box {
	background: #FFFFFF;
	border-radius: 16px;
	padding: 40px;
	width: 420px;
	text-align: center;
	box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.15);
}

h2 {
	color: #092967;
	margin-bottom: 20px;
	font-weight: bold;
}

.form-control {
	margin-bottom: 15px;
	border-radius: 8px;
	border: 1px solid #ccc;
}

.btn-register {
	background-color: #092967;
	border: none;
	color: #fff;
	font-weight: bold;
	border-radius: 30px;
	padding: 12px;
	width: 100%;
	transition: 0.3s;
}

.btn-register:hover {
	background-color: #01263f;
}

.extra-text {
	margin-top: 15px;
	font-size: 14px;
	color: #555;
}

.extra-text a {
	color: #FF6B35;
	text-decoration: none;
}

.extra-text a:hover {
	text-decoration: underline;
}
</style>
</head>
<body>

	<div class="register-box">
		<h2>Registration</h2>
		<form action="RegisterAddServe" method="post">
			<input type="text" class="form-control" name="uname"
				placeholder="Enter your username" required /> <input
				type="password" class="form-control" name="password"
				placeholder="Enter your password" required /> <input type="text"
				class="form-control" name="nm" placeholder="Enter your full name"
				required /> <input type="submit" class="btn btn-register"
				value="Register" />
		</form>
		<div class="extra-text">
			<p>
				Already have an account? <a href="LOGIN.jsp">Login here</a>
			</p>
		</div>
	</div>

</body>
</html>
