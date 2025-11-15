<%@page import="Model.Product"%>
<%@page import="Model.Category"%>
<%@page import="java.util.*"%>
<%@page import="java.util.stream.Collectors"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.List"%>

<%
    
    List<Product> productList = (List<Product>) session.getAttribute("productList");
    List<Category> categoryList = (List<Category>) session.getAttribute("categoryList");

    int currentPage = 1;
    int recordsPerPage = 9;
    
    if (request.getParameter("recordsPerPage") != null) {
        recordsPerPage = Integer.parseInt(request.getParameter("recordsPerPage"));
    }
    if (request.getParameter("page") != null){
        currentPage = Integer.parseInt(request.getParameter("page"));
    }
    
    String filter = request.getParameter("filter");
    if (filter == null) {
        filter = "All";
    }
    
    String searchQuery = request.getParameter("search");
    if (searchQuery == null) {
        searchQuery = "";
    }
    
    // Create a map to store products by category
    Map<String, List<Product>> productsByCategory = new HashMap<>();
    for (Product product : productList) {
        String categoryId = product.getCatId().getCatId();
        if (!productsByCategory.containsKey(categoryId)) {
            productsByCategory.put(categoryId, new ArrayList<>());
        }
        productsByCategory.get(categoryId).add(product);
    }
    
    // Calculate total number of products for all categories excluding deleted products
    int totalProducts = 0;
    for (Product product : productList) {
        if (!"DELETED".equals(product.getProdStatus())) {
            totalProducts++;
        }
    }
    
    // Filter products based on category
    List<Product> filteredCategory;
    if ("All".equals(filter)) {
        filteredCategory = productList; // Show all products
    } else {
        filteredCategory = productsByCategory.getOrDefault(filter, new ArrayList<>());
    }
    
    // Capture searchQuery in final or effectively final variable
    final String search = searchQuery.toLowerCase();
    
    // Filter products based on search query
    List<Product> filteredProducts = new ArrayList<>();
    for (Product product : filteredCategory) {
        // Check if the product matches the search query and is not marked as deleted
        if (Product.isProductMatchingSearch(product, search) && !"DELETED".equals(product.getProdStatus())) {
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



<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <title>Greenery Mart</title>
        <meta content="width=device-width, initial-scale=1.0" name="viewport">
        <meta content="" name="keywords">
        <meta content="" name="description">

        <!-- Google Web Fonts -->
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@400;600&family=Raleway:wght@600;800&display=swap" rel="stylesheet"> 

        <!-- Icon Font Stylesheet -->
        <link rel="stylesheet" href="https://use.fontawesome.com/releases/v5.15.4/css/all.css"/>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

        <!-- Libraries Stylesheet -->
        <link href="lib/lightbox/css/lightbox.min.css" rel="stylesheet">
        <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">

        <!-- Customized Bootstrap Stylesheet -->
        <link href="css/bootstrap.min.css" rel="stylesheet">

        <!-- Template Stylesheet -->
        <link href="css/style.css" rel="stylesheet">
        <style>
            .border{
                border: 1px solid #ffb524 !important;
            }
        </style>
    </head>

    <body>
        <!-- Spinner Start -->
        <div id="spinner" class="show w-100 vh-100 bg-white position-fixed translate-middle top-50 start-50  d-flex align-items-center justify-content-center">
            <div class="spinner-grow text-primary" role="status"></div>
        </div>
        <!-- Spinner End -->

        <!-- Navbar start -->
        <%@ include file="header.jsp" %>
        <!-- Navbar End -->

        <!-- Single Page Header start -->
        <div class="container-fluid page-header py-5">
            <h1 class="text-center text-white display-6">Products</h1>
        </div>
        <!-- Single Page Header End -->

        <!-- Fruits Shop Start-->
        <div class="container-fluid fruite py-5">
            <div class="container py-5">
                <% if (!searchQuery.isEmpty()) { %>
                <h1 class="mb-4">Search Result :</h1>
                <% } else if ("All".equals(filter)) { %>
                <h1 class="mb-4">All Products</h1>
                <% } else { 
                    // Find the category name based on the selected category ID
                    String categoryName = "";
                    for (Category category : categoryList) {
                        if (category.getCatId().equals(filter)) {
                            categoryName = category.getCatName();
                            break;
                        }
                    }
                %>
                <h1 class="mb-4"><%= categoryName %></h1> <!-- Display the selected category name -->
                <% } %>
                <div class="row g-4">
                    <div class="col-lg-12">
                        <div class="row g-4">
                            <div class="col-lg-3">
                                <!-- Categories and Price Section -->
                                <div class="row g-4">
                                    <div class="col-lg-12 mb-4">
                                        <div class="input-group w-100 mx-auto d-flex ">
                                            <form action="" method="GET" class="w-100">
                                                <input type="search" class="form-control p-3" placeholder="Search products" name="search" aria-describedby="search-icon-1">
                                                <button type="submit" class="btn btn-primary" style="margin-top:4px">Search</button>
                                            </form>
                                        </div>
                                    </div>
                                    <div class="col-lg-12">
                                        <!-- Categories Section -->
                                        <div class="mb-3">
                                            <h4>Categories</h4>
                                            <ul class="list-unstyled fruite-categorie">
                                                <li>
                                                    <div class="d-flex justify-content-between fruite-name">
                                                        <a href="?filter=All" class="category-link">All Categories</a>
                                                        <span><%= totalProducts %></span> <!-- Display total number of products -->
                                                    </div>
                                                </li>
                                                <% for(Category category : categoryList) { 
                                                    if (!"DELETED".equals(category.getCatStatus())) {
                                                %>
                                                <li>
                                                    <div class="d-flex justify-content-between fruite-name">
                                                        <a href="?filter=<%= category.getCatId() %>" class="category-link">
                                                            <i class="fas fa-apple-alt me-2"></i><%= category.getCatName() %>
                                                        </a>
                                                        <% 
                                                            // Calculate total number of products for the current category in the original product list
                                                            int totalCategoryProducts = 0;
                                                            for (Product product : productList) {
                                                                if (product.getCatId().equals(category) && !"DELETED".equals(product.getProdStatus())) {
                                                                    totalCategoryProducts++;
                                                                }
                                                            }
                                                        %>
                                                        <span><%= totalCategoryProducts %></span>
                                                    </div>
                                                </li>
                                                <% } 
                                                }%>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-9">
                                <!-- Product Display Section -->
                                <div class="row g-4 justify-content-center">
                                    <% if (currentPageProducts.isEmpty()) { %>
                                    <div class="col-md-12 text-center">
                                        <% if (!"All".equals(filter) && filteredCategory.isEmpty()) { %>
                                        <h3>There's No Product in This Category</h3>
                                        <% } else if (!searchQuery.isEmpty() && filteredProducts.isEmpty()) { %>
                                        <h3>No Such Product</h3>
                                        <% } else { %>
                                        <h3>No products found</h3>
                                        <% } %>
                                    </div>
                                    <% } else { %>
                                    <% for (Product product : currentPageProducts) { %>
                                    <div class="col-md-6 col-lg-6 col-xl-4 product-item" data-category="<%= product.getCatId().getCatId() %>">
                                        <div class="rounded position-relative fruite-item border">
                                            <%-- Conditionally add link based on product quantity --%>
                                            <% if (product.getProdQty() > 0) { %>
                                            <a href="productDetails.jsp?prodId=<%= product.getProdId() %>">
                                                <% } %>
                                                <div class="fruite-img">
                                                    <img src="data:image/jpeg;base64, <%= product.getProdPicBase64() %>" class="img-fluid w-100 rounded-top" alt="product">
                                                </div>
                                                <%-- Close link if product quantity is greater than 0 --%>
                                                <% if (product.getProdQty() > 0) { %>
                                            </a>
                                            <% } %>
                                            <div class="text-white bg-secondary px-3 py-1 rounded position-absolute" style="top: 10px; left: 10px;"><%= product.getCatId().getCatName() %></div>
                                            <div class="p-4 border-top rounded-bottom">
                                                <h4><%= product.getProdName() %></h4>
                                                <p><%= product.getProdDesc() %></p>
                                                <p>Stock: <%= product.getProdQty() %></p>
                                                <div class="d-flex justify-content-between flex-lg-wrap">
                                                    <p class="text-dark fs-5 fw-bold mb-0">RM <%= String.format("%.2f", product.getProdPrice()) %></p>
                                                    <%-- Check if product quantity is greater than 0 --%>
                                                    <% if (product.getProdQty() > 0) { %>
                                                    <a href="productDetails.jsp?prodId=<%= product.getProdId() %>" class="btn border border-secondary rounded-pill px-3 text-primary"><i class="fa fa-shopping-bag me-2 text-primary"></i> View Details</a>
                                                    <% } else { %>
                                                    <button class="btn border border-secondary rounded-pill px-3 text-primary" disabled><i class="fa fa-shopping-bag me-2 text-primary"></i> Out of Stock</button>
                                                    <% } %>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <% } %>

                                    <% } %>
                                </div>
                                <!-- Pagination Section -->
                                <div class="row g-4 justify-content-center">
                                    <div class="col-12">
                                        <div class="pagination d-flex justify-content-center mt-5">
                                            <a href="?page=1" class="rounded">&laquo;</a>
                                            <% for (int i = 1; i <= totalPages; i++) { %>
                                            <a href="?page=<%= i %>" class="rounded <%= i == currentPage ? "active" : "" %>"><%= i %></a>
                                            <% } %>
                                            <a href="?page=<%= totalPages %>" class="rounded">&raquo;</a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Fruits Shop End-->

        <!-- Footer Start -->
        <%@ include file="footer.jsp" %>
        <!-- Footer End -->

        <!-- Back to Top -->
        <a href="#" class="btn btn-primary border-3 border-primary rounded-circle back-to-top"><i class="fa fa-arrow-up"></i></a>   

        <!-- JavaScript Libraries -->
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.4/jquery.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="lib/easing/easing.min.js"></script>
        <script src="lib/waypoints/waypoints.min.js"></script>
        <script src="lib/lightbox/js/lightbox.min.js"></script>
        <script src="lib/owlcarousel/owl.carousel.min.js"></script>

        <!-- Template Javascript -->
        <script src="js/main.js"></script>
    </body>
</html>
