<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
    <jsp:include page="NAVADMIN.jsp"></jsp:include>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Company</title>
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

.company-box {
	background: #FFFFFF;
	border-radius: 16px;
	padding: 40px;
	width: 450px;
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

.btn-save {
	background-color: #092967;
	border: none;
	color: #fff;
	font-weight: bold;
	border-radius: 30px;
	padding: 12px;
	width: 100%;
	transition: 0.3s;
}

.btn-save:hover {
	background-color: #01263f;
}
</style>
</head>
<body>

	<div class="company-box">
		<h2>Add Company</h2>
		<form action="ADDCOMPANYSERVE" method="post">
			<input type="text" class="form-control" name="companyid"
				placeholder="Enter Company ID" required> 
				<input type="text"
				class="form-control" name="compnm" placeholder="Enter Company Name"
				required> 
				<input type="text" class="form-control"
				name="phno" placeholder="Enter Phone Number" required> 
				<input
				type="email" class="form-control" name="email"
				placeholder="Enter Email" required> 
				<input type="text"
				class="form-control" name="address" placeholder="Enter Address"
				required> 
				<input type="submit" class="btn btn-save"
				value="Save">
		</form>
	</div>

</body>
</html>
