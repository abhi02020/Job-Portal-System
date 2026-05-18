<%@page import="master.dao.JOBDAO"%>
<%@page import="master.dao.COMPANYDAO"%>
<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
    <jsp:include page="NAVADMIN.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JOB LIST</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
	crossorigin="anonymous">
</head>
<body>
	<div style="width: 50%; margin: 50px auto">
		<h2 class="text-dark">JOB LIST</h2>
		<table class="table table-hover table-stripped table-bordered">
			<thead class="table-dark">
				<tr>
					<th>JOB ID</th>
					<th>JOB NAME</th>
					<th>JOB TYPE</th>
					<th>DOMAIN</th>
					<th>VALID UPTO</th>
					<th>YEAR OF EXPERIENCE</th>
					<th>COMPANY ID</th>
				</tr>
			</thead>
			<tbody>
				<%
				JOBDAO jdao = new JOBDAO();
				ResultSet rs = jdao.getData();
				while(rs.next()){
					
			%>
				<tr>
					<td><%= rs.getString(1) %></td>
					<td><%= rs.getString(2) %></td>
					<td><%= rs.getString(3) %></td>
					<td><%= rs.getString(4) %></td>
					<td><%= rs.getString(5) %></td>
					<td><%= rs.getString(6) %></td>
					<td><%= rs.getString(7) %></td>
				</tr>

				<%} %>
			</tbody>
		</table>
	</div>

</body>
</html>