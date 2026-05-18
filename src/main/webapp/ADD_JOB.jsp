<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
    <jsp:include page="NAVADMIN.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Job</title>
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
	box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.15);
}

h2 {
	color: #092967;
	margin-bottom: 20px;
	font-weight: bold;
	text-align: center;
}

.form-control, .form-select {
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

	<div class="job-box">
		<h2>Add Job</h2>
		<form action="ADDJOBSERVE" method="post">
			<input type="text" class="form-control" name="jobid"
				placeholder="Enter Job ID" required> <input type="text"
				class="form-control" name="jobnm" placeholder="Enter Job Name"
				required> <select class="form-select" name="jobtype"
				required>
				<option value="" disabled selected>Select Job Type</option>
				<option value="FullTime">Full Time</option>
				<option value="PartTime">Part Time</option>
				<option value="Internship">Internship</option>
			</select> <select class="form-select" name="domain" required>
				<option value="" disabled selected>Select Domain</option>
				<option value="IT">IT</option>
				<option value="Finance">Finance</option>
				<option value="Marketing">Marketing</option>
			</select> <input type="date" class="form-control" name="validupto" required>
			<input type="number" class="form-control" name="yrexp"
				placeholder="Enter Years of Experience" required> <input
				type="text" class="form-control" name="companyid"
				placeholder="Enter Company ID" required> <input
				type="submit" class="btn btn-save" value="Save">
		</form>
	</div>

</body>
</html>
