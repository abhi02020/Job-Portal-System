<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Registration</title>

<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700&display=swap"
	rel="stylesheet">

<link rel="stylesheet" href="JOBSEEKER.css">
<style>
body {
	font-family: 'Inter', sans-serif;
	background: linear-gradient(135deg, #2c3e50, #34495e);
	margin: 0;
	padding: 0;
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
}

.apply-container {
	background: #fff;
	padding: 30px 40px;
	border-radius: 12px;
	box-shadow: 0px 6px 18px rgba(0, 0, 0, 0.25);
	width: 100%;
	max-width: 550px;
	text-align: center;
}

.apply-container h2 {
	color: #2c3e50;
	margin-bottom: 25px;
	font-weight: 700;
}

.form-row {
	display: flex;
	gap: 15px;
	margin-bottom: 20px;
}

.form-control {
	flex: 1;
	padding: 12px;
	border: 1px solid #ccc;
	border-radius: 8px;
	font-size: 15px;
	outline: none;
	transition: 0.3s ease;
}

.form-control:focus {
	border-color: #3498db;
	box-shadow: 0 0 6px rgba(52, 152, 219, 0.5);
}

.btn-apply {
	width: 100%;
	background: #3498db;
	color: #fff;
	padding: 14px;
	border: none;
	border-radius: 8px;
	font-size: 16px;
	font-weight: 600;
	cursor: pointer;
	transition: 0.3s ease;
}

.btn-apply:hover {
	background: #2980b9;
}
</style>
</head>
<body>
	<div class="apply-container">

		<h2>Create an Account</h2>
		<form action="ADDREGISTERSERVE" method="post">
			<div class="form-row">
				<input type="text" class="form-control" name="uname"
					placeholder="Enter Username" required /> <input type="password"
					class="form-control" name="password" placeholder="Enter Password"
					required />
			</div>
			<div class="form-row">
				<input type="text" class="form-control" name="uphno"
					placeholder="Enter Phone Number" required /> <input type="email"
					class="form-control" name="email" placeholder="Enter Email"
					required />
			</div>
			<div class="form-row">
				<input type="text" class="form-control" name="domain"
					placeholder="Enter Domain" required /> <input type="number"
					class="form-control" name="yrexp" placeholder="Years of Experience"
					required />
			</div>
			<input type="submit" class="btn btn-apply" value="REGISTER" />
		</form>
	</div>
</body>
</html>
