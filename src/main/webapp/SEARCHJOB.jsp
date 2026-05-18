<%@page import="java.sql.ResultSet"%>
<%@page import="master.dao.JOBDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Jobs</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        .btn-custom {
            background-color: #092967;
            border-color: #092967;
            color: white;
        }
        .btn-custom:hover {
            background-color: #061e4a; /* A slightly darker shade for hover */
            border-color: #061e4a;
            color: white;
        }
    </style>
</head>
<body>

    <jsp:include page="NAVCLIENT.jsp"></jsp:include>

    <div class="container mt-5">
        <div class="card shadow-sm">
            <div class="card-body p-4">
                <h2 class="card-title mb-4" style="color: #092967;">Search for Jobs by Domain</h2>
                <form action="SEARCHJOB.jsp" method="post">
                    <div class="input-group mb-3">
                        <input type="text" class="form-control form-control-lg" name="domain" placeholder="e.g., Software Development, IT" required/>
                        <button type="submit" class="btn btn-custom btn-lg">
                            <i class="bi bi-search"></i> Search
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <%
            // Get the search term from the request
            String domain = request.getParameter("domain");
            boolean searchPerformed = domain != null && !domain.trim().isEmpty();
        %>

        <% if (searchPerformed) { %>
            <div class="card shadow-sm mt-5">
                <div class="card-header">
                    <h4>Search Results for: <%= domain %></h4>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover table-bordered align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Job ID</th>
                                    <th>Job Title</th>
                                    <th>Job Type</th>
                                    <th>Domain</th>
                                    <th>Application Deadline</th>
                                    <th>Years of Experience</th>
                                    <th>Company ID</th>
                                </tr>
                            </thead>
                            <tbody>
                            <%
                                JOBDAO jdao = new JOBDAO();
                                ResultSet rs = jdao.searchFid(domain);
                                boolean hasResults = false; // Flag to check if any results were found

                                while(rs.next()){
                                    hasResults = true; // Set flag to true as we have at least one result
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
                            <%
                                } // end while loop
                                
                                // If after the loop, no results were found, display a message
                                if (!hasResults) {
                            %>
                                <tr>
                                    <td colspan="7" class="text-center">
                                        <div class="alert alert-warning mb-0">
                                            No jobs found matching your criteria. Please try another search.
                                        </div>
                                    </td>
                                </tr>
                            <%
                                }
                                // It's good practice to close the result set
                                if (rs != null) {
                                    rs.close();
                                }
                            %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        <% } else { %>
            <div class="text-center mt-5">
                <p class="lead text-muted">Please enter a domain above to start your job search.</p>
            </div>
        <% } %>

    </div> 
</body>
</html>