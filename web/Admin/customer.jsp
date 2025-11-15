<%@page import="Model.Customer" %>
<%@page import="Model.CustomerService" %>
<%@page import="java.util.*"%>

<%
    List<Customer> custList = (List<Customer>) session.getAttribute("custList");
    
    int currentPage = 1;
    int recordsPerPage = 10;
    if (request.getParameter("page") != null)
        currentPage = Integer.parseInt(request.getParameter("page"));

    if (request.getParameter("recordsPerPage") != null) {
        recordsPerPage = Integer.parseInt(request.getParameter("recordsPerPage"));
    }
    
    String filter = request.getParameter("filter");
    if (filter == null) {
        filter = "All";
    }
    
    List<Customer> filteredStatus = new ArrayList<>();
    for (Customer customer : custList) {
        if ("All".equals(filter) || customer.getStatus().equals(filter)) {
            filteredStatus.add(customer);
        }
    }
    
    int totalRecords = filteredStatus.size();
    int totalPages = (int) Math.ceil((double) totalRecords / recordsPerPage);
    currentPage = Math.min(currentPage, totalPages);
    int startIndex = (currentPage - 1) * recordsPerPage;
    int endIndex = Math.min(startIndex + recordsPerPage, totalRecords);
    startIndex = Math.max(0, startIndex);
    endIndex = Math.max(startIndex, endIndex);
    List<Customer> currentPageCustomers = filteredStatus.subList(startIndex, endIndex);
%>

<!DOCTYPE html>
<html lang="en"> 
    <head>
        <title>Customer</title>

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
                            <h1 class="app-page-title mb-0">Customer</h1>
                        </div>
                        <div class="col-auto">
                            <div class="page-utilities">
                                <div class="row g-2 justify-content-start justify-content-md-end align-items-center">
                                    <div class="col-auto">
                                        <form class="table-search-form row gx-1 align-items-center" action="../displayCustomerList" method="post" >
                                            <div class="col-auto">
                                                <input type="text" id="searchCustEmail" name="searchCustEmail" class="form-control search-orders" placeholder="Search by Customer Email">
                                            </div>
                                            <div class="col-auto">
                                                <button type="submit" class="btn app-btn-secondary">Search</button>
                                            </div>
                                        </form>

                                    </div><!--//col-->
                                    <div class="col-auto">
                                        <select class="form-select w-auto" id="statusFilter">
                                            <option value="All" <% if ("All".equals(filter)) { %> selected <% } %>>All</option>
                                            <option value="Active" <% if ("Active".equals(filter)) { %> selected <% } %>>Active</option>
                                            <option value="Deleted" <% if ("Deleted".equals(filter)) { %> selected <% } %>>Deleted</option>
                                        </select>
                                    </div>
                                </div><!--//row-->
                            </div><!--//table-utilities-->
                        </div><!--//col-auto-->
                        <% if (staffRole.equals("manager")) { %>
                        <div>	
                            <div class="col-auto d-flex flex-row-reverse">
                                <a class="btn app-btn-secondary" href="addCustForm.jsp">
                                    <svg xmlns="http://www.w3.org/2000/svg" x="0px" y="0px" width="20" height="20" viewBox="0 0 50 50" fill="currentColor" style="padding-bottom: 3px">
                                    <path d="M 25 2 C 12.309295 2 2 12.309295 2 25 C 2 37.690705 12.309295 48 25 48 C 37.690705 48 48 37.690705 48 25 C 48 12.309295 37.690705 2 25 2 z M 25 4 C 36.609824 4 46 13.390176 46 25 C 46 36.609824 36.609824 46 25 46 C 13.390176 46 4 36.609824 4 25 C 4 13.390176 13.390176 4 25 4 z M 24 13 L 24 24 L 13 24 L 13 26 L 24 26 L 24 37 L 26 37 L 26 26 L 37 26 L 37 24 L 26 24 L 26 13 L 24 13 z"></path>
                                    </svg>
                                    Add New Customer
                                </a>
                            </div>
                        </div>
                        <% } %>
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
                                                    <th class="cell">Email</th>
                                                    <th class="cell">Name</th>
                                                    <th class="cell">Phone Number</th>
                                                    <th class="cell">Address</th>
                                                    <th class="cell">Status</th>
                                                    <% if (staffRole.equals("manager")) { %>
                                                    <th class="cell">Action</th>
                                                    <% } %>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% int rowNum = startIndex + 1; %>
                                                <% for (Customer customers : currentPageCustomers) { %>
                                                <tr>
                                                    <td class="cell"><%= rowNum++ %></td>
                                                    <td class="cell"><%= customers.getCustEmail() %></td>
                                                    <td class="cell"><%= customers.getCustName() %></td>
                                                    <td class="cell"><%= customers.getCustPhone() %></td>
                                                    <td class="cell"><%= customers.getCustAddress() %></td>
                                                    <td class="cell">
                                                        <span class="badge
                                                              <% if (customers.getStatus().equals("Active")) { %>
                                                              bg-success
                                                              <% } else { %>
                                                              bg-danger
                                                              <% } %>">
                                                            <%= customers.getStatus() %>
                                                        </span>
                                                    </td>

                                                    <% if (!customers.getStatus().equals("Deleted")) { %>
                                                        <% if (staffRole.equals("manager")) { %>
                                                        <td class="cell">    
                                                            <a class="btn-sm app-btn-secondary" href="editCustForm.jsp?custEmail=<%= customers.getCustEmail() %>">Edit</a>
                                                            <a class="btn-sm app-btn-secondary" href="confirmDeleteCust.jsp?custEmail=<%= customers.getCustEmail() %>">Delete</a>
                                                        </td>
                                                        <% } %>
                                                    <% } else { %>
                                                    <td class="cell" style="padding: 0px;"></td>
                                                    <% } %>
                                                </tr>
                                                <% } %>
                                            </tbody>
                                        </table>
                                    </div><!--//table-responsive-->

                                </div><!--//app-card-body-->		
                            </div><!--//app-card-->
                            <nav class="app-pagination">
                                <ul class="pagination justify-content-center">
                                    <% if (currentPage > 1) { %>
                                    <li class="page-item">
                                        <a class="page-link" href="customer.jsp?page=<%= currentPage - 1 %>&recordsPerPage=<%= recordsPerPage %>&filter=<%= filter %>">Previous</a>
                                    </li>
                                    <% } %>
                                    <% for (int i = 1; i <= totalPages; i++) { %>
                                    <li class="page-item <%= currentPage == i ? "active" : "" %>">
                                        <a class="page-link" href="customer.jsp?page=<%= i %>&recordsPerPage=<%= recordsPerPage %>&filter=<%= filter %>"><%= i %></a>
                                    </li>
                                    <% } %>
                                    <% if (currentPage < totalPages) { %>
                                    <li class="page-item">
                                        <a class="page-link" href="customer.jsp?page=<%= currentPage + 1 %>&recordsPerPage=<%= recordsPerPage %>&filter=<%= filter %>">Next</a>
                                    </li>
                                    <% } %>
                                </ul>
                            </nav><!--//app-pagination-->

                        </div><!--//tab-pane-->
                    </div><!--//tab-content-->
                </div><!--//container-fluid-->
            </div><!--//app-content-->

            <footer class="app-footer">
                <div class="container text-center py-3">

                </div>
            </footer><!--//app-footer-->

        </div><!--//app-wrapper-->  

        <!-- Javascript -->          
        <script src="assets/plugins/popper.min.js"></script>
        <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>  
        <script>

            // Function to show the success message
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
            // Call the function when the page loads
            window.onload = showSuccessMessage;

            document.getElementById('statusFilter').addEventListener('change', function () {
                var status = this.value;
                var url = new URL(window.location.href);
                url.searchParams.set('filter', status);
                window.location.href = url.href;
            });
        </script>


        <!-- Page Specific JS -->
        <script src="assets/js/app.js"></script> 

    </body>
</html> 

