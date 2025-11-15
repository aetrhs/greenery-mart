<%@page import="Model.Product" %>
<%@page import="Model.Category" %>
<%@page import="java.util.*"%>

<%
    List<Product> productList = (List) session.getAttribute("productList");
    List<Category> categoryList = (List<Category>) session.getAttribute("categoryList");


    //status and pagination
    int currentPage = 1;
    int recordsPerPage = 5;
    if (request.getParameter("page") != null)
        currentPage = Integer.parseInt(request.getParameter("page"));

    if (request.getParameter("recordsPerPage") != null) {
        recordsPerPage = Integer.parseInt(request.getParameter("recordsPerPage"));
    }
    //filter status
    String filter = request.getParameter("filter");
    if (filter == null) {
        filter = "All";
    }

    List<Product> filteredProducts = new ArrayList<>();
    for (Product product : productList) {
        if ("All".equals(filter) || product.getProdStatus().equals(filter)) {
            filteredProducts.add(product);
        }
    }
    
    int totalRecords = filteredProducts.size();
    int totalPages = (int) Math.ceil((double) totalRecords / recordsPerPage);
    currentPage = Math.min(currentPage, totalPages);
    int startIndex = (currentPage - 1) * recordsPerPage;
    int endIndex = Math.min(startIndex + recordsPerPage, totalRecords);
    startIndex = Math.max(0, startIndex);
    endIndex = Math.max(startIndex, endIndex);
    List<Product> currentPageProducts = filteredProducts.subList(startIndex, endIndex);
%>

</script>
<!DOCTYPE html>
<html lang="en"> 
    <head>
        <title>Product</title>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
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
                            <h1 class="app-page-title mb-0">Product</h1>
                        </div>
                        <div class="col-auto">
                            <div class="page-utilities">
                                <div class="row g-2 justify-content-start justify-content-md-end align-items-center">
                                    <div class="col-auto">
                                        <form class="table-search-form row gx-1 align-items-center mb-0" action="../ViewProduct" method="post">
                                            <div class="col-auto">
                                                <input type="text" id="searchProdId" name="searchProdId" class="form-control search-orders" placeholder="Search by Product ID">
                                            </div>
                                            <div class="col-auto">
                                                <button type="submit" class="btn app-btn-secondary">Search</button>
                                            </div>
                                        </form>
                                    </div><!--//col-->
                                    
                                    <div class="col-auto">
                                        <select class="form-select w-auto" id="statusFilter">
                                            <option value="All" <% if ("All".equals(filter)) { %> selected <% } %>>All</option>
                                            <option value="AVAILABLE" <% if ("AVAILABLE".equals(filter)) { %> selected <% } %>>Available</option>
                                            <option value="DELETED" <% if ("DELETED".equals(filter)) { %> selected <% } %>>Deleted</option>
                                        </select>
                                    </div>

                                    <div class="col-auto">				
                                        <a class="btn app-btn-primary" href="addProductForm.jsp">
                                            <svg xmlns="http://www.w3.org/2000/svg" x="0px" y="0px" width="20" height="20" viewBox="0 0 50 50" fill="currentColor" style="padding-bottom: 3px">
                                            <path d="M 25 2 C 12.309295 2 2 12.309295 2 25 C 2 37.690705 12.309295 48 25 48 C 37.690705 48 48 37.690705 48 25 C 48 12.309295 37.690705 2 25 2 z M 25 4 C 36.609824 4 46 13.390176 46 25 C 46 36.609824 36.609824 46 25 46 C 13.390176 46 4 36.609824 4 25 C 4 13.390176 13.390176 4 25 4 z M 24 13 L 24 24 L 13 24 L 13 26 L 24 26 L 24 37 L 26 37 L 26 26 L 37 26 L 37 24 L 26 24 L 26 13 L 24 13 z"></path>
                                            </svg>
                                            Add New Product
                                        </a>
                                    </div>
                                </div><!--//row-->
                            </div><!--//table-utilities-->
                        </div><!--//col-auto-->

                    </div><!--//row-->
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
                                                    <th class="cell">Description</th>
                                                    <th class="cell">Price</th>
                                                    <th class="cell">Picture</th>
                                                    <th class="cell">Quantity</th>
                                                    <th class="cell">Category</th>
                                                    <th class="cell">Status</th>
                                                    <th class="cell">Action</th>
                                                    <th class="cell"></th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% int rowNum = startIndex + 1; %>
                                                <% for (Product products : currentPageProducts) { %>
                                                <tr>
                                                    <td class="cell"><%= rowNum++ %></td>
                                                    <td class="cell"><%= products.getProdId() %></td>
                                                    <td class="cell"><%= products.getProdName() %></td>
                                                    <td class="cell"><%= products.getProdDesc() %></td>
                                                    <td class="cell"><%= products.getProdPrice() %></td>
                                                    <td class="cell">
                                                        <% if (products.getProdPic() == null) { %>
                                                        <img class="profile-image" src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_-Ss-poGbiYUaFQVFP_0ZB27I2zFkClPuDgh2akMzMg&s" alt="Default Product Image" style="width: 60px; height: 60px">
                                                        <% } else { %>
                                                        <img src="data:image/png;base64, <%= products.getProdPicBase64() %>" style="width: 60px; height: 60px">
                                                        <% } %>
                                                    </td>

                                                    <td class="cell"><%= products.getProdQty() %></td>
                                                    <td class="cell">
                                                        <%
                                                            String catName = (String) session.getAttribute("catName" + products.getProdId());
                                                            if (catName != null) {
                                                        %>
                                                        <%= catName %>
                                                        <% } else { %>
                                                        N/A
                                                        <% } %>
                                                    </td>
                                                    <td class="cell">
                                                        <span class="badge 
                                                        <% if (products.getProdStatus().equals("AVAILABLE")) { %>
                                                          bg-success
                                                        <% } else { %>
                                                          bg-danger
                                                        <% } %>">
                                                          <%= products.getProdStatus() %>
                                                        </span>
                                                      </td>
                                                    <% if (products.getProdStatus().equals("AVAILABLE")) { %>
                                                    <td class="cell">
                                                        <% if (staffRole.equals("staff")) { %>
                                                        <div style="margin-bottom: 3px;">
                                                            <a class="btn-sm app-btn-secondary" href="editProductForm.jsp?prodId=<%= products.getProdId() %>">Edit</a>
                                                        </div>
                                                        <% } else if (staffRole.equals("manager")) { %>
                                                        <div style="margin-bottom: 3px;">
                                                            <a class="btn-sm app-btn-secondary" href="editProductForm.jsp?prodId=<%= products.getProdId() %>">Edit</a>
                                                        </div>
                                                        <div>
                                                            <a class="btn-sm app-btn-secondary" href="confirmDeleteProduct.jsp?prodId=<%= products.getProdId() %>">Delete</a>
                                                        </div>
                                                        <% } %>
                                                    </td>

                                                    <!-- Other table data if needed -->
                                                    <% }else %>
                                                    <td class="cell" style="padding: 0px;"></td>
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
                                            <a class="page-link" href="product.jsp?page=<%= currentPage - 1 %>&recordsPerPage=<%= recordsPerPage %>&filter=<%= filter %>">Previous</a>
                                        </li>
                                    <% } %>
                                    <% for (int i = 1; i <= totalPages; i++) { %>
                                        <li class="page-item <%= currentPage == i ? "active" : "" %>">
                                            <a class="page-link" href="product.jsp?page=<%= i %>&recordsPerPage=<%= recordsPerPage %>&filter=<%= filter %>"><%= i %></a>
                                        </li>
                                    <% } %>
                                    <% if (currentPage < totalPages) { %>
                                        <li class="page-item">
                                            <a class="page-link" href="product.jsp?page=<%= currentPage + 1 %>&recordsPerPage=<%= recordsPerPage %>&filter=<%= filter %>">Next</a>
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
            document.getElementById('statusFilter').addEventListener('change', function () {
                var status = this.value;
                var url = new URL(window.location.href);
                url.searchParams.set('filter', status);
                window.location.href = url.href;
            });
            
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


        <!-- Page Specific JS -->
        <script src="assets/js/app.js"></script> 

    </body>
</html> 
