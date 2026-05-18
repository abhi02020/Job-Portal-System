<%@page import="java.sql.ResultSet"%>
<%@page import="master.dao.JOBAPPLYDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Job Applications</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body {
            background-color: #f8f9fa; /* A light, neutral background */
        }
    </style>
</head>
<body>

    <jsp:include page="NAVCLIENT.jsp"></jsp:include>

    <div class="container mt-5">
        <%
            String uname = request.getParameter("uname");
            boolean searchPerformed = uname != null && !uname.trim().isEmpty();
        %>

        <div class="card shadow-sm">
            <div class="card-header bg-white py-3">
                <h2 class="mb-0">
                    <i class="bi bi-file-earmark-text text-primary"></i> 
                    My Job Application History
                </h2>
            </div>
            <div class="card-body">
                <% if (searchPerformed) { %>
                    <h5 class="card-title mb-4">Showing applications for: <span class="fw-bold"><%= uname %></span></h5>
                    <div class="table-responsive">
                        <table class="table table-hover table-bordered align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Username</th>
                                    <th>Job ID</th>
                                    <th>Job Title</th>
                                    <th>Job Type</th>
                                    <th>Domain</th>
                                    <th>Application Deadline</th>
                                    <th>Date Applied</th>
                                </tr>
                            </thead>
                            <tbody>
                            <%
                                ResultSet rs = null;
                                boolean hasResults = false;
                                try {
                                    JOBAPPLYDAO jdao = new JOBAPPLYDAO();
                                    rs = jdao.jobview(uname);
                                    while(rs.next()){
                                        hasResults = true;
                            %>
                                <tr>
                                    <td><%= rs.getString(1) %></td>
                                    <td><%= rs.getString(2) %></td>
                                    <td><%= rs.getString(3) %></td>
                                    <td><%= rs.getString(4) %></td>
                                    <td><%= rs.getString(5) %></td>
                                    <td><%= rs.getString(6) %></td>
                                    <td><%= rs.getDate(7) %></td>
                                </tr>
                            <%
                                    } // end while

                                    if (!hasResults) {
                            %>
                                <tr>
                                    <td colspan="7" class="text-center">
                                        <div class="alert alert-info mb-0">No applications found for this user.</div>
                                    </td>
                                </tr>
                            <%
                                    }
                                } catch (Exception e) {
                            %>
                                <tr>
                                    <td colspan="7" class="text-center">
                                        <div class="alert alert-danger mb-0">An error occurred while retrieving application data.</div>
                                    </td>
                                </tr>
                            <%
                                } finally {
                                    if (rs != null) {
                                        rs.close();
                                    }
                                }
                            %>
                            </tbody>
                        </table>
                    </div>
                <% } else { %>
                    <!-- This message shows if the page is loaded without a username -->
                    <div class="alert alert-warning">
                        <strong>No user specified.</strong> Please access this page by searching for a user's applications.
                    </div>
                <% } %>
            </div>
        </div>
    </div>

</body>
</html>