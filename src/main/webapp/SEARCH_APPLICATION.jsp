	<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
    <jsp:include page="NAVCLIENT.jsp"></jsp:include>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Job</title>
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

.job-box {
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
}

.btn-search {
	background-color: #092967;
	border: none;
	color: #fff;
	font-weight: bold;
	border-radius: 30px;
	padding: 12px;
	width: 100%;
}

.btn-search:hover {
	background-color: #01263f;
	color: white;
}
</style>
</head>
<body>

	<div class="job-box">
		<h2>Search Application</h2>
		<form action="JOBAPPLIED.jsp" method="post">
			<input type="text" class="form-control" name="uname"
				placeholder="Enter Username" required> <input type="submit"
				class="btn btn-search" value="Search">
		</form>
	</div>

</body>
</html>
