<%@page import="Model.Product"%>
<%@page import="Model.Category" %>
<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%
    List<Product> productList = (List<Product>) session.getAttribute("productList");
    List<Category> categoryList = (List<Category>) session.getAttribute("categoryList");
    if (categoryList == null) {
        out.println("Error: Category list is not available.");
        return;
    }

    // Fetch the product object
    String prodId = request.getParameter("prodId");
    Product product = null;
    for (Product p : productList) {
        if (p.getProdId().equals(prodId)) {
            product = p;
            break;
        }
    }

    // Check if product is found
    if (product != null) {
        // Fetch the category associated with the product
        Category category = product.getCatId();
            // Display the category name
            String categoryName = category.getCatName();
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
            <h1 class="text-center text-white display-6">Product Details</h1>
        </div>
        <!-- Single Page Header End -->


        <!-- Single Product Start -->
        <div class="container-fluid py-5 mt-5">
            <div class="container py-5">
                <div class="row g-4 mb-5">
                    <div class="col-lg-8 col-xl-9">
                        <div class="row g-4">
                            <div class="col-lg-6">
                                <div class="border rounded">
                                    <a href="#">
                                        <img src="data:image/jpeg;base64, <%= product.getProdPicBase64() %>" class="img-fluid w-100 rounded-top" alt="product">
                                    </a>
                                </div>
                            </div>
                            <div class="col-lg-6">
                                <h4 class="fw-bold mb-3"><%= product.getProdName() %></h4>
                                <p class="mb-3">Category: <%= categoryName %></p>
                                <h5 class="fw-bold mb-3">RM <%= String.format("%.2f", product.getProdPrice()) %></h5>
                                <!-- Add other product attributes here -->
                                <p class="mb-4"><%= product.getProdDesc() %></p>
                                <!-- Add other product details here -->
                                <!-- Add other product attributes here -->
                                <p class="mb-4">Stock: <%= product.getProdQty() %></p>
                                <!-- Add other product details here -->

                                <div class="input-group quantity mb-5" style="width: 100px;">
                                    <div class="input-group-btn">
                                        <button class="btn btn-sm btn-minus rounded-circle bg-light border" >
                                            <i class="fa fa-minus"></i>
                                        </button>
                                    </div>
                                    <input id="quantityInput" type="text" class="form-control form-control-sm text-center border-0" value="1">
                                    <div class="input-group-btn">
                                        <button class="btn btn-sm btn-plus rounded-circle bg-light border">
                                            <i class="fa fa-plus"></i>
                                        </button>
                                    </div>
                                </div>
                                <%  if (session.getAttribute("customerLogin") != null){ %>
                                <a id="addToCartLink"  onclick="return addToCart('<%= product.getProdId() %>')" 
                                   class="btn border border-secondary rounded-pill px-4 py-2 mb-4 text-primary">
                                    <i class="fa fa-shopping-bag me-2 text-primary"></i> Add to cart
                                </a>
                                <% } else { %>                                
                                <a href="../signup.jsp" class="btn border border-secondary rounded-pill px-4 py-2 mb-4 text-primary">Sign up and purchase now!</a>
                                <% } %>
                                <a onclick="history.back()" class="btn border border-secondary rounded-pill px-4 py-2 mb-4 text-primary"><i class="fa fa-arrow-left me-2 text-primary"></i> Back</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Single Product End -->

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
        
        <script>
            function addToCart(prodId) {
                var quantityInput = document.getElementById('quantityInput');
                var quantity = parseInt(quantityInput.value);
                var maxQuantity = <%= product.getProdQty() %>; 

                if (quantity > maxQuantity) {
                    alert('Quantity exceeds available stock!');
                    return false; 
                } else {
                    console.log(prodId,quantity);
                    window.location.href = "../AddToCart?prodId=" + prodId + "&qty="+quantity;
                    return true;
                }
            }
        </script>
    </body>
</html>
<%
    } else {
        out.println("Error: Product with ID " + prodId + " not found.");
    }
%>
