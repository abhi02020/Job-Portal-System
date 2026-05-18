<%@page import="master.dao.COMPANYDAO"%>
<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
    <jsp:include page="NAVADMIN.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>COMPANY LIST</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
	crossorigin="anonymous">
</head>
<body>
	<div style="width: 50%; margin: 50px auto">
		<h2 class="text-dark">COMPANY AVAILABLE</h2>
		<table class="table table-hover table-stripped table-bordered">
			<thead class="table-dark">
				<tr>
					<th>COMPANY ID</th>
					<th>COMPANY NAME</th>
					<th>PHONE NUMBER</th>
					<th>EMAIL</th>
					<th>ADDRESS</th>
				</tr>
			</thead>
			<tbody>
				<%
				COMPANYDAO cdao = new COMPANYDAO();
				ResultSet rs = cdao.getData();
				while(rs.next()){
					
			%>
				<tr>
					<td><%= rs.getString(1) %></td>
					<td><%= rs.getString(2) %></td>
					<td><%= rs.getString(3) %></td>
					<td><%= rs.getString(4) %></td>
					<td><%= rs.getString(5) %></td>
				</tr>

				<%} %>
			</tbody>
		</table>
	</div>

</body>
</html>