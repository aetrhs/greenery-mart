<%@page import="java.util.*" %>
<%@page import="Model.SalesReport" %>
<jsp:useBean id="product" scope="session" class="Model.Product" />

<%
    List<SalesReport> productList = (List)session.getAttribute("top10products");
%>

<!DOCTYPE html>
<html lang="en"> 
    <head>
        <title>Top 10 Products Sold</title>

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
        <%@ include file="navbar.jsp" %>

        <div class="app-wrapper">

            <div class="app-content pt-3 p-md-3 p-lg-4">
                <div class="container-xl">

                    <div class="row g-3 mb-4 align-items-center justify-content-between">
                        <div class="col-auto">
                            <h1 class="app-page-title mb-0">Top 10 Products Sold</h1>
                        </div>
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
                                                    <th class="cell">Product ID</th>
                                                    <th class="cell">Product Name</th>
                                                    <th class="cell">Product Description</th>
                                                    <th class="cell">Total Items Sold</th>
                                                    <th class="cell"></th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% int rowNum = 1; %>
                                                <% for (SalesReport ps : productList) { %>
                                                <tr>
                                                    <td class="cell"><%= rowNum++ %></td>
                                                    <td class="cell"><%= ps.getProdId() %></td>
                                                    <td class="cell"><%= ps.getProdName() %></td>
                                                    <td class="cell"><%= ps.getProdDesc() %></td>
                                                    <td class="cell"><%= ps.getTotalItemsSold() %></td>
                                                </tr>
                                                <% } %>                                                
                                            </tbody>
                                        </table>
                                    </div><!--//table-responsive-->
                                </div><!--//app-card-body-->		
                            </div><!--//app-card-->						
                        </div><!--//tab-pane-->                        
                    </div><!--//tab-content-->

                    <input class="btn app-btn-secondary" type="button" value="Back" onclick="history.back()">

                </div><!--//container-fluid-->
            </div><!--//app-content-->

        </div><!--//app-wrapper-->    					

        <!-- Javascript -->          
        <script src="assets/plugins/popper.min.js"></script>
        <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>  


        <!-- Page Specific JS -->
        <script src="assets/js/app.js"></script> 

    </body>
</html> 

