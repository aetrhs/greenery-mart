<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="Model.Orders" %>
<%@page import="Model.OrdersService" %>
<%@page import="java.util.*, java.text.SimpleDateFormat, jakarta.servlet.http.*"%>

<%
    List<Orders> orderList = (List<Orders>) session.getAttribute("ordersList");
    String selectedStatus = (String) session.getAttribute("selectedStatus");
    if (selectedStatus == null) {
        selectedStatus = "All";
    }
%>
<!DOCTYPE html>
<html lang="en"> 
    <head>
        <title>Orders</title>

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
                <div id="successMessage" class="alert alert-success alert-dismissible fade show" role="alert" style="display:none;">
                    <strong>${sessionScope.successMessage}</strong>
                </div>
                <div class="container-xl">

                    <div class="row g-3 mb-4 align-items-center justify-content-between">
                        <div class="col-auto">
                            <h1 class="app-page-title mb-0">Orders</h1>
                        </div>
                        <div class="col-auto">
                            <div class="page-utilities">
                                <div class="row g-2 justify-content-start justify-content-md-end align-items-center">
                                    <div class="col-auto">
                                        <form class="table-search-form row gx-1 align-items-center" method="post" action="../displayOrderList">
                                            <div class="col-auto">
                                                <input type="text" id="search-orders" name="search-orders" class="form-control search-orders" placeholder="Search By Order ID">
                                            </div>
                                            <div class="col-auto">
                                                <button type="submit" class="btn app-btn-secondary">Search</button>
                                            </div>
                                        </form>
                                    </div><!--//col-->
                                    <div class="col-auto">
                                        <form method="post" action="../displayOrderList" style="display:flex;">
                                            <select class="form-select w-auto" id="statusFilter" name="status">
                                                <option value="All" <%= selectedStatus.equals("All") ? "selected" : "" %>>All</option>
                                                <option value="Packaging" <%= selectedStatus.equals("Packaging") ? "selected" : "" %>>Packaging</option>
                                                <option value="Shipping" <%= selectedStatus.equals("Shipping") ? "selected" : "" %>>Shipping</option>
                                                <option value="Delivered" <%= selectedStatus.equals("Delivered") ? "selected" : "" %>>Delivered</option>
                                            </select>
                                            <button type="submit" class="btn app-btn-secondary" style="margin-left: 5px;">Filter</button>
                                        </form>
                                    </div>
                                </div><!--//row-->
                            </div><!--//table-utilities-->
                        </div><!--//col-auto-->
                    </div><!--//row-->

                    <div class="tab-content" id="orders-table-tab-content">
                        <!-- All Order Details -->
                        <div class="tab-pane fade show active" id="orders-all" role="tabpanel" aria-labelledby="orders-all-tab">
                            <div class="app-card app-card-orders-table shadow-sm mb-5">
                                <div class="app-card-body">
                                    <div class="table-responsive">
                                        <table class="table app-table-hover mb-0 text-left">
                                            <thead>
                                                <tr>
                                                    <th class="cell">No</th>
                                                    <th class="cell">Order ID</th>
                                                    <th class="cell">Payment ID</th>
                                                    <th class="cell">Order Date</th>
                                                    <th class="cell">Order Time</th>
                                                    <th class="cell">Status</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% int rowNum = 1; %>
                                                <% for (Orders orders : orderList) { %>
                                                <tr>
                                                    <td class="cell"><%= rowNum++ %></td>
                                                    <td class="cell"><%= orders.getOrderId() %></td>
                                                    <td class="cell"><%= orders.getPaymentId().getPaymentId() %></td>
                                                    <td class="cell"><%= new SimpleDateFormat("yyyy-MM-dd").format(orders.getOrderDate()) %></td>
                                                    <td class="cell"><%= new SimpleDateFormat("HH:mm:ss").format(orders.getOrderTime()) %></td>
                                                    <td class="cell">
                                                        <form method="post" action="../editOrderStatus">
                                                            <input type="hidden" name="orderId" id="orderId" value="<%=orders.getOrderId()%>">
                                                            <select name="status" id="status" style="width:110px">
                                                                <option selected value="<%= orders.getDeliveryStatus() %>"><%= orders.getDeliveryStatus() %></option>
                                                                <% if (orders.getDeliveryStatus().equals("Packaging")) { %>
                                                                <option value="Shipping">Shipping</option>
                                                                <option value="Delivered">Delivered</option>
                                                                <% } else if (orders.getDeliveryStatus().equals("Shipping")) { %>
                                                                <option value="Packaging">Packaging</option>
                                                                <option value="Delivered">Delivered</option>
                                                                <% } else { %>
                                                                <option value="Packaging">Packaging</option>
                                                                <option value="Shipping">Shipping</option>
                                                                <% } %>
                                                            </select>

                                                            <button type="submit" id="submit-btn" class="btn-sm app-btn-secondary">Save Changes</button>   
                                                        </form>
                                                    </td>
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

