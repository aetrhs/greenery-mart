<!DOCTYPE html>
<html lang="en"> 
    <head>
        <title>Dashboard</title>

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

                    <h1 class="app-page-title">Dashboard</h1>

                    <% if (staffRole.equals("staff")) { %>
                    <div class="row g-4 mb-4">
                        <div class="col-6 col-lg-3">
                            <div class="app-card app-card-stat shadow-sm h-100">
                                <div class="app-card-body p-3 p-lg-4">
                                    <h4 class="stats-type mb-1">Total Orders</h4>
                                    <div class="stats-figure"><%= session.getAttribute("ordersCount") %></div>

                                </div><!--//app-card-body-->
                                <a class="app-card-link-mask" href="../displayOrderList"></a>
                            </div><!--//app-card-->
                        </div><!--//col-->

                        <div class="col-6 col-lg-3">
                            <div class="app-card app-card-stat shadow-sm h-100">
                                <div class="app-card-body p-3 p-lg-4">
                                    <h4 class="stats-type mb-1">Total Products</h4>
                                    <div class="stats-figure"><%= session.getAttribute("productCount") %></div>

                                </div><!--//app-card-body-->
                                <a class="app-card-link-mask" href="../ViewProduct"></a>
                            </div><!--//app-card-->
                        </div><!--//col-->
                        <div class="col-6 col-lg-3">
                            <div class="app-card app-card-stat shadow-sm h-100">
                                <div class="app-card-body p-3 p-lg-4">
                                    <h4 class="stats-type mb-1">Total Categories</h4>
                                    <div class="stats-figure"><%= session.getAttribute("categoryCount") %></div>

                                </div><!--//app-card-body-->
                                <a class="app-card-link-mask" href="../ViewCategory"></a>
                            </div><!--//app-card-->
                        </div><!--//col-->
                        <div class="col-6 col-lg-3">
                            <div class="app-card app-card-stat shadow-sm h-100">
                                <div class="app-card-body p-3 p-lg-4">
                                    <h4 class="stats-type mb-1">Total Customers</h4>
                                    <div class="stats-figure"><%= session.getAttribute("customerCount") %></div>
                                </div><!--//app-card-body-->
                                <a class="app-card-link-mask" href="../displayCustomerList"></a>
                            </div><!--//app-card-->
                        </div><!--//col-->
                    </div><!--//row-->
                    <% } else if (staffRole.equals("manager")) { %>
                    <div class="row g-4 mb-4">
                        <div class="col-6 col-lg-3">
                            <div class="app-card app-card-stat shadow-sm h-100">
                                <div class="app-card-body p-3 p-lg-4">
                                    <h4 class="stats-type mb-1">Total Orders</h4>
                                    <div class="stats-figure"><%= session.getAttribute("ordersCount") %></div>

                                </div><!--//app-card-body-->
                                <a class="app-card-link-mask" href="../displayOrderList"></a>
                            </div><!--//app-card-->
                        </div><!--//col-->

                        <div class="col-6 col-lg-3">
                            <div class="app-card app-card-stat shadow-sm h-100">
                                <div class="app-card-body p-3 p-lg-4">
                                    <h4 class="stats-type mb-1">Total Products</h4>
                                    <div class="stats-figure"><%= session.getAttribute("productCount") %></div>

                                </div><!--//app-card-body-->
                                <a class="app-card-link-mask" href="../ViewProduct"></a>
                            </div><!--//app-card-->
                        </div><!--//col-->
                        <div class="col-6 col-lg-3">
                            <div class="app-card app-card-stat shadow-sm h-100">
                                <div class="app-card-body p-3 p-lg-4">
                                    <h4 class="stats-type mb-1">Total Categories</h4>
                                    <div class="stats-figure"><%= session.getAttribute("categoryCount") %></div>

                                </div><!--//app-card-body-->
                                <a class="app-card-link-mask" href="../ViewCategory"></a>
                            </div><!--//app-card-->
                        </div><!--//col-->
                        <div class="col-6 col-lg-3">
                            <div class="app-card app-card-stat shadow-sm h-100">
                                <div class="app-card-body p-3 p-lg-4">
                                    <h4 class="stats-type mb-1">Total Employees</h4>
                                    <div class="stats-figure"><%= session.getAttribute("employeeCount") %></div>
                                </div><!--//app-card-body-->
                                <a class="app-card-link-mask" href="../displayEmployeeList"></a>
                            </div><!--//app-card-->
                        </div><!--//col-->
                        <div class="col-6 col-lg-3">
                            <div class="app-card app-card-stat shadow-sm h-100">
                                <div class="app-card-body p-3 p-lg-4">
                                    <h4 class="stats-type mb-1">Total Customers</h4>
                                    <div class="stats-figure"><%= session.getAttribute("customerCount") %></div>
                                </div><!--//app-card-body-->
                                <a class="app-card-link-mask" href="../displayCustomerList"></a>
                            </div><!--//app-card-->
                        </div><!--//col-->
                    </div><!--//row-->                    
                    <% } %>
                </div><!--//container-fluid-->
            </div><!--//app-content-->
        </div><!--//app-wrapper-->    					


        <!-- Javascript -->          
        <script src="assets/plugins/popper.min.js"></script>
        <script src="assets/plugins/bootstrap/js/bootstrap.min.js"></script>  

        <!-- Charts JS -->
        <script src="assets/plugins/chart.js/chart.min.js"></script> 
        <script src="assets/js/index-charts.js"></script> 

        <!-- Page Specific JS -->
        <script src="assets/js/app.js"></script> 

    </body>
</html> 

