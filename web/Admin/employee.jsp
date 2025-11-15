<%@page import="Model.Employee" %>
<%@page import="Model.EmployeeService" %>
<%@page import="java.util.*"%>
<%@ page import="java.util.Base64" %>

<%
    List<Employee> empList = (List)session.getAttribute("empList");
%>

<!DOCTYPE html>
<html lang="en"> 
    <head>
        <title>Employee</title>

        <!-- Meta -->
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <meta name="description" content="Portal - Bootstrap 5 Admin Dashboard Template For Developers">
        <meta name="author" content="Xiaoying Riley at 3rd Wave Media">    
        <link rel="shortcut icon" href="favicon.ico"> 

        <!-- FontAwesome JS-->
        <script defer src="assets/plugins/fontawesome/js/all.min.js"></script>

        <!-- App CSS -->  
        <link id="theme-style" rel="stylesheet" href="assets/css/portal.css">

    </head> 

    <body class="app">   	
        <!--//app-header-->
        <%@ include file="navbar.jsp"%>

        <div class="app-wrapper">
            <div class="app-content pt-3 p-md-3 p-lg-4">

                <div id="successMessage" class="alert alert-success alert-dismissible fade show" role="alert" style="display:none;">
                    <strong>${sessionScope.successMessage}</strong>
                </div>
                <div class="container-xl">

                    <div class="row g-3 mb-4 align-items-center justify-content-between">
                        <div class="col-auto">
                            <h1 class="app-page-title mb-0">Employee</h1>
                        </div>
                        <div class="col-auto">
                            <div class="page-utilities">
                                <div class="row g-2 justify-content-start justify-content-md-end align-items-center">
                                    <div class="col-auto">
                                        <form class="table-search-form row gx-1 align-items-center" method="post" action="../displayEmployeeList">
                                            <div class="col-auto">
                                                <input type="text" id="searchEmpId" name="searchEmpId" class="form-control search-orders" placeholder="Search by Employee ID">
                                            </div>
                                            <div class="col-auto">
                                                <button type="submit" class="btn app-btn-secondary">Search</button>
                                            </div>
                                        </form>

                                    </div><!--//col-->
                                </div><!--//row-->
                            </div><!--//table-utilities-->
                        </div><!--//col-auto-->
                        <div>	
                            <div class="col-auto d-flex flex-row-reverse">
                                <a class="btn app-btn-secondary" href="addEmpForm.jsp">
                                    <svg xmlns="http://www.w3.org/2000/svg" x="0px" y="0px" width="20" height="20" viewBox="0 0 50 50" fill="currentColor" style="padding-bottom: 3px">
                                    <path d="M 25 2 C 12.309295 2 2 12.309295 2 25 C 2 37.690705 12.309295 48 25 48 C 37.690705 48 48 37.690705 48 25 C 48 12.309295 37.690705 2 25 2 z M 25 4 C 36.609824 4 46 13.390176 46 25 C 46 36.609824 36.609824 46 25 46 C 13.390176 46 4 36.609824 4 25 C 4 13.390176 13.390176 4 25 4 z M 24 13 L 24 24 L 13 24 L 13 26 L 24 26 L 24 37 L 26 37 L 26 26 L 37 26 L 37 24 L 26 24 L 26 13 L 24 13 z"></path>
                                    </svg>
                                    Add New Employee
                                </a>
                            </div>
                        </div>
                    </div><!--//row-->

                    <!--Table content start -->
                    <div class="tab-content" id="orders-table-tab-content">
                        <div class="tab-pane fade show active" id="orders-all" role="tabpanel" aria-labelledby="orders-all-tab">
                            <div class="app-card app-card-orders-table shadow-sm mb-5">
                                <div class="app-card-body">
                                    <div class="table-responsive">
                                        <table class="table app-table-hover mb-0 text-left">
                                            <thead>
                                                <tr>
                                                    <th class="cell">No</th>
                                                    <th class="cell">ID</th>
                                                    <th class="cell">Name</th>
                                                    <th class="cell">Email</th>
                                                    <th class="cell">Phone Number</th>
                                                    <th class="cell">Designation</th>
                                                    <th class="cell">Picture</th>
                                                    <th class="cell">Action</th>
                                                    <th class="cell"></th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% int rowNum = 1; %>
                                                <% for (Employee employees : empList) { %>
                                                <tr>
                                                    <td class="cell"><%= rowNum++ %></td>
                                                    <td class="cell"><%= employees.getEmpId() %></td>
                                                    <td class="cell"><%= employees.getEmpName() %></td>
                                                    <td class="cell"><%= employees.getEmpEmail() %></td>
                                                    <td class="cell"><%= employees.getEmpPhone() %></td>
                                                    <td class="cell"><%= employees.getEmpRole() %></td>
                                                    <td class="cell">
                                                        <% if (employees.getEmpPic() == null) { %>
                                                        <img class="profile-image" src="assets/images/default-profile-photo.jpg" alt="Default Profile Image" style="width: 60px; height: 60px">
                                                        <% } else { %>
                                                        <img src="data:image/png;base64, <%= employees.getEmpPicBase64() %>" style="width: 60px; height: 60px">
                                                        <% } %>
                                                    </td>
                                                    <% if (employees.getEmpId().equals("E001")) { %>
                                                    <td class="cell">    
                                                        <a class="btn-sm app-btn-secondary" href="editEmpForm.jsp?empId=<%= employees.getEmpId() %>">Edit</a>                                                        
                                                    </td>
                                                    <% } else { %>
                                                    <td class="cell">    
                                                        <a class="btn-sm app-btn-secondary" href="editEmpForm.jsp?empId=<%= employees.getEmpId() %>">Edit</a>                                                        
                                                        <a class="btn-sm app-btn-secondary" href="confirmDeleteEmp.jsp?empId=<%= employees.getEmpId() %>">Delete</a>
                                                    </td>
                                                    <% } %>
                                                </tr>
                                                <% } %>
                                            </tbody>
                                        </table>
                                    </div><!--//table-responsive-->

                                </div><!--//app-card-body-->		
                            </div><!--//app-card-->
                        </div><!--//tab-pane-->
                    </div><!--//tab-content-->
                </div><!--//container-fluid-->
            </div><!--//app-content-->


        </div><!--//app-wrapper-->  

        <!-- Javascript -->          
        <script src="assets/plugins/popper.min.js"></script>
        <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>  

        <!-- Page Specific JS -->
        <script src="assets/js/app.js"></script> 

        <script>
            function showSuccessMessage() {
                if ('${not empty sessionScope.successMessage}' === 'true') {
                    document.getElementById('successMessage').style.display = 'block';
                    setTimeout(function () {
                        document.getElementById('successMessage').style.display = 'none';
                    }, 3000);
            <%
                session.removeAttribute("successMessage");
            %>
                }
            }
            window.onload = showSuccessMessage;
        </script>

    </body>
</html> 

