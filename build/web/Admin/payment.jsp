<%@page import="java.util.*" %>
<%@page import="Model.PaymentMade" %>
<jsp:useBean id="aaa" scope="session" class="Model.PaymentMade" />

<%
    List<PaymentMade> paymentList = (List)session.getAttribute("paymentList");
    
      String filter = request.getParameter("filter");
    if (filter == null) {
        filter = "All";
    }
    List<PaymentMade> filteredPayment = new ArrayList<>();
    for (PaymentMade payment : paymentList) {
        if ("All".equals(filter) || payment.getPaymentMethod().equals(filter)) {
            filteredPayment.add(payment);
        }
    }
    
    HttpSession sessionValue = request.getSession();
    Object object = sessionValue.getAttribute("value");
    String value = (object != null)?object.toString():" ";
%>
<!DOCTYPE html>
<html lang="en"> 
    <head>
        <title>Payment</title>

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
                            <h1 class="app-page-title mb-0">Payment</h1>
                        </div>
                        <div class="col-auto">
                            <div class="page-utilities">
                                <div class="row g-2 justify-content-start justify-content-md-end align-items-center">
                                    <div class="col-auto">
                                        <form class="table-search-form row gx-1 align-items-center" action="../payment" method="get">
                                            <div class="col-auto">
                                                <input type="text" id="searchorders" name="searchorders" class="form-control search-orders" placeholder="Search Payment ID/ Name/ Email" value="<%= value %>">
                                            </div>
                                            <div class="col-auto">
                                                <button type="submit" class="btn app-btn-secondary">Search</button>
                                            </div>
                                        </form>

                                    </div><!--//col-->
                                    <div class="col-auto">

                                        <select class="form-select w-auto" id="statusFilter">
                                            <option value="All" <% if ("All".equals(filter)) { %> selected <% } %>>All</option>
                                            <option value="COD" <% if ("COD".equals(filter)) { %> selected <% } %>>COD</option>
                                            <option value="CARD" <% if ("CARD".equals(filter)) { %> selected <% } %>>CARD</option>
                                            <option value="E-WALLET" <% if ("E-WALLET".equals(filter)) { %> selected <% } %>>E-WALLET</option>
                                            <option value="BANK TRANSFER" <% if ("BANK TRANSFER".equals(filter)) { %> selected <% } %>>BANK TRANSFER</option>
                                        </select>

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
                                                    <th class="cell">Payment ID</th>
                                                    <th class="cell">Paid By</th>
                                                    <th class="cell">Customer Email</th>
                                                    <th class="cell">Total Amount Paid</th>
                                                    <th class="cell">Date</th>
                                                    <th class="cell">Time</th>
                                                    <th class="cell">Payment Method</th>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <% if ("All".equals(filter)) { %>
                                                 <% System.out.println(filter); %>
                                                <% int rowNum = 1; %>
                                                <% for (PaymentMade pm : paymentList) { %>
                                                <tr>
                                                    <td class="cell"><%= rowNum++ %></td>
                                                    <td class="cell"><%= pm.getPaymentId() %></td>
                                                    <td class="cell"><%= pm.getCustName() %></td>
                                                    <td class="cell"><%= pm.getCustEmail() %></td>
                                                    <td class="cell"><%= pm.getTotalPrice() %></td>
                                                    <td class="cell"><%= pm.getPaymentDate() %></td>
                                                    <td class="cell"><%= pm.getPaymentTime() %></td>
                                                    <td class="cell"><%= pm.getPaymentMethod() %></td>
                                                </tr>
                                                <% }}else{  %> 
                                                 <% int rowNum = 1; %>
                                                 <% for (PaymentMade pm : paymentList) { %>
                                                 <% System.out.println(filter); %>
                                                  <% System.out.println(pm.getPaymentMethod()); %>
                                                <% if(pm.getPaymentMethod().equals(filter)){ %>
                                               
                                                <tr>
                                                    <td class="cell"><%= rowNum++ %></td>
                                                    <td class="cell"><%= pm.getPaymentId() %></td>
                                                    <td class="cell"><%= pm.getCustName() %></td>
                                                    <td class="cell"><%= pm.getCustEmail() %></td>
                                                    <td class="cell"><%= pm.getTotalPrice() %></td>
                                                    <td class="cell"><%= pm.getPaymentDate() %></td>
                                                    <td class="cell"><%= pm.getPaymentTime() %></td>
                                                    <td class="cell"><%= pm.getPaymentMethod() %></td>
                                                </tr>    
                                                        
                                                         <% }}} %>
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
        <script>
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

