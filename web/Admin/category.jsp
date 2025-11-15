<%@ page import="Model.Category" %>
<%@ page import="java.util.*" %>

<%
    List<Category> categoryList = (List<Category>) session.getAttribute("categoryList");
    
    String selectedStatus = (String) session.getAttribute("selectedStatus");
    if (selectedStatus == null) {
        selectedStatus = "All";
    }

%>


<!DOCTYPE html>
<html lang="en"> 
    <head>
        <title>Category</title>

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
                            <h1 class="app-page-title mb-0">Category</h1>
                        </div>
                        <div class="col-auto">
                            <div class="page-utilities">
                                <div class="row g-2 justify-content-start justify-content-md-end align-items-center">
                                    <div class="col-auto">
                                        <form class="table-search-form row gx-1 align-items-center mb-0" action="../ViewCategory" method="post">
                                            <div class="col-auto">
                                                <input type="text" id="search-category" name="search-category" class="form-control search-orders" placeholder="Search by Category ID">
                                            </div>
                                            <div class="col-auto">
                                                <button type="submit" class="btn app-btn-secondary">Search</button>
                                            </div>
                                        </form>
                                    </div><!--//col-->
                                    <div class="col-auto">
                                        <form method="post" action="../ViewCategory" style="display:flex;">
                                            <select class="form-select w-auto" id="statusFilter" name="status">
                                                <option value="All" <%= selectedStatus.equals("All") ? "selected" : "" %>>All</option>
                                                <option value="AVAILABLE" <%= selectedStatus.equals("AVAILABLE") ? "selected" : "" %>>AVAILABLE</option>
                                                <option value="DELETED" <%= selectedStatus.equals("DELETED") ? "selected" : "" %>>DELETED</option>                                                
                                            </select>
                                            <button type="submit" class="btn app-btn-secondary" style="margin-left: 5px;">Filter</button>
                                        </form>
                                    </div>
                                    <div class="col-auto">				
                                        <a class="btn app-btn-primary" href="addCategoryForm.jsp">
                                            <svg xmlns="http://www.w3.org/2000/svg" x="0px" y="0px" width="20" height="20" viewBox="0 0 50 50" fill="currentColor" style="padding-bottom: 3px">
                                            <path d="M 25 2 C 12.309295 2 2 12.309295 2 25 C 2 37.690705 12.309295 48 25 48 C 37.690705 48 48 37.690705 48 25 C 48 12.309295 37.690705 2 25 2 z M 25 4 C 36.609824 4 46 13.390176 46 25 C 46 36.609824 36.609824 46 25 46 C 13.390176 46 4 36.609824 4 25 C 4 13.390176 13.390176 4 25 4 z M 24 13 L 24 24 L 13 24 L 13 26 L 24 26 L 24 37 L 26 37 L 26 26 L 37 26 L 37 24 L 26 24 L 26 13 L 24 13 z"></path>
                                            </svg>
                                            Add New Category
                                        </a>
                                    </div>
                                </div><!--//row-->
                            </div><!--//table-utilities-->
                        </div><!--//col-auto-->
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
                                                    <th class="cell">Category Name</th>
                                                    <th class="cell">Total Products</th>
                                                    <th class="cell">Status</th>
                                                    <th class="cell">Action</th>
                                                    <th class="cell"></th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% int rowNum = 1; %>
                                                <% for (Category category : categoryList) { %>
                                                <tr>
                                                    <td class="cell"><%= rowNum++ %></td>
                                                    <td class="cell"><%= category.getCatId() %></td>
                                                    <td class="cell"><%= category.getCatName() %></td>
                                                    <td class="cell"><%= category.getTotalProducts(category) %></td>
                                                    <td class="cell">
                                                        <span class="badge
                                                              <% if (category.getCatStatus().equals("AVAILABLE")) { %>
                                                              bg-success
                                                              <% } else { %>
                                                              bg-danger
                                                              <% } %>">
                                                            <%= category.getCatStatus() %>
                                                        </span>
                                                    </td>
                                                    <% if (category.getCatStatus().equals("AVAILABLE")) { %>
                                                        <% if (staffRole.equals("staff")) { %>
                                                        <td class="cell">    
                                                            <a class="btn-sm app-btn-secondary" href="editCategoryForm.jsp?catId=<%= category.getCatId() %>">Edit</a>                                                                                                                    
                                                        </td>
                                                        <% } else if (staffRole.equals("manager")) { %>
                                                        <td class="cell">    
                                                            <a class="btn-sm app-btn-secondary" href="editCategoryForm.jsp?catId=<%= category.getCatId() %>">Edit</a>                                                        
                                                            <a class="btn-sm app-btn-secondary" style="background-color:red; color:white;" href="confirmDeleteCategory.jsp?catId=<%= category.getCatId() %>">Delete</a>
                                                        </td>
                                                        <% } %>
                                                    <% }else{ %>
                                                    <td></td>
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
            <footer class="app-footer">
                <div class="container text-center py-3">
                    <!-- Footer content -->
                </div>
            </footer><!--//app-footer-->
        </div><!--//app-wrapper-->  
        <!-- Javascript -->          
        <script src="assets/plugins/popper.min.js"></script>
        <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>  
        <!-- Page Specific JS -->
        <script src="assets/js/app.js"></script> 

        <script>
            function showSuccessMessage() {
                if (document.getElementById('successMessage') && '${not empty sessionScope.successMessage}' === 'true') {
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
