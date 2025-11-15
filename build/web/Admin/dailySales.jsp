<%-- 
    Document   : dailySales
    Created on : 22 Apr 2024, 1:22:58 pm
    Author     : User
--%>

<%@page import="java.util.*" %>
<%@page import="Model.SalesReport" %>
<jsp:useBean id="dailyReport" scope="session" class="Model.SalesReport" />

<%
    List<SalesReport> dailySalesReport = (List)session.getAttribute("dailySales");
    Double totalSales = (Double) session.getAttribute("totalSales");   
%>

<!DOCTYPE html>
<html lang="en"> 
    <head>
        <title>Daily Sales Report</title>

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
                            <h1 class="app-page-title mb-0">Daily Sales Report</h1>
                        </div>
                        <div class="col-auto">
                            <div class="page-utilities">
                                <div class="row g-2 justify-content-start justify-content-md-end align-items-center">
                                    <div class="col-auto">
                                        <form class="table-search-form row gx-1 align-items-center" method="get" action="../dailySales">
                                            <div class="col-auto">
                                                <input type="text" id="searchorders" name="searchorders" class="form-control search-orders" placeholder="Search by Product ID/ Name">
                                            </div>
                                            <div class="col-auto">
                                                <input type="submit" class="btn app-btn-secondary" value="Search">
                                            </div>
                                        </form>

                                    </div><!--//col-->
                                    <div class="col-auto">

                                        <form action="../dailySales" class="form-select w-auto" method="post">
                                            <input type="date" id="daily" name="daily">
                                            <input type="submit">
                                        </form>
                                    </div>
                                    <div class="col-auto">						    
                                        <a class="btn app-btn-secondary" href="../top10Products?top10=daily">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="1em" height="1em" viewBox="0 0 16 16" fill="currentColor" class="bi bi-file-earmark-ruled">
                                            <path d="M14 14V4.5L9.5 0H4a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h8a2 2 0 0 0 2-2M9.5 3A1.5 1.5 0 0 0 11 4.5h2V9H3V2a1 1 0 0 1 1-1h5.5zM3 12v-2h2v2zm0 1h2v2H4a1 1 0 0 1-1-1zm3 2v-2h7v1a1 1 0 0 1-1 1zm7-3H6v-2h7z"/>
                                            </svg>
                                            Top 10 Product
                                        </a>
                                    </div>
                                </div><!--//row-->
                            </div><!--//table-utilities-->
                        </div><!--//col-auto-->
                    </div><!--//row-->

                    <div style="margin-bottom: 10px;">
                        <input style="text-align: center" class="form-control" type="text" id="today" name="today" value="Date: <%= session.getAttribute("todayDate") %>" disabled>
                    </div>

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
                                                    <th class="cell">Product Price(RM)</th>
                                                    <th class="cell">Quantity Sold</th>
                                                    <th class="cell">Subtotal(RM)</th>
                                                    <th class="cell"></th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% int rowNum = 1; %>
                                                <% for (SalesReport dsr : dailySalesReport) { %>
                                                <tr>
                                                    <td class="cell"><%= rowNum++ %></td>
                                                    <td class="cell"><%= dsr.getProdId() %></td>
                                                    <td class="cell"><%= dsr.getProdName() %></td>
                                                    <td class="cell"><%= String.format("%.2f", dsr.getProdPrice()) %></td>
                                                    <td class="cell"><%= dsr.getQty() %></td>
                                                    <td class="cell"><%= String.format("%.2f", dsr.getSubtotal()) %></td>
                                                </tr>
                                                <% } %>
                                                <tr>
                                                    <th></th>
                                                    <th></th>
                                                    <th></th>
                                                    <th></th>
                                                    <th>Total Sales(RM)</th>
                                                    <th rowspan="1"><%= String.format("%.2f", totalSales) %></th>
                                                </tr>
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

    </body>
</html> 


