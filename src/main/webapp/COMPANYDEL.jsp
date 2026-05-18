<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
    <jsp:include page="NAVADMIN.jsp"></jsp:include>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Company</title>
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

.delete-box {
	background: #FFFFFF;
	border-radius: 16px;
	padding: 40px;
	width: 420px;
	text-align: center;
	box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.15);
}

h2 {
	color: #d9534f;
	margin-bottom: 20px;
	font-weight: bold;
}

.form-control {
	margin-bottom: 15px;
	border-radius: 8px;
	border: 1px solid #ccc;
}

.btn-delete {
	background-color: #d9534f;
	border: none;
	color: #fff;
	font-weight: bold;
	border-radius: 30px;
	padding: 12px;
	width: 100%;
	transition: 0.3s;
}

.btn-delete:hover {
	background-color: #a94442;
}
</style>
</head>
<body>

	<div class="delete-box">
		<h2>Delete Company</h2>
		<form action="DELCOMPANYSERVE" method="post">
			<input type="text" class="form-control" name="companyid"
				placeholder="Enter Company ID" required> <input
				type="submit" class="btn btn-delete" value="Delete">
		</form>
	</div>

</body>
</html>
