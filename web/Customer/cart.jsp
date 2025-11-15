<%@page import="Model.Product" %>
<%@page import="Model.CartItem" %>
<%@page import="java.util.*"%>
<%
    List<Product> productList = (List)session.getAttribute("productList");
    List<CartItem> cartItemList = (List)session.getAttribute("cartItemList");
    String cartId = (String)session.getAttribute("cartId");
    Double totalSubtotal = (double)session.getAttribute("totalSubtotal");
    Double discountedAmount = (Double)session.getAttribute("discountedAmount");
    Boolean discountApplied = (Boolean)session.getAttribute("discountApplied");
    String updateError = (String) session.getAttribute("updateError");
    if (updateError != null && updateError.equals("true")){
    %>
    <script>
        alert("Quantity entered is more than available quantity.");
        window.location.href = "../displayCartItems";
    </script>
    <% 
        session.removeAttribute("updateError");
    }
    
    Boolean productAlreadyInCart = (Boolean) session.getAttribute("productAlreadyInCart");
    if (productAlreadyInCart != null && productAlreadyInCart) {
%>
    <script>
        alert("Product is already in cart");
        window.location.href = "../displayCartItems";
    </script>
<%
        session.removeAttribute("productAlreadyInCart");
    }

%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="utf-8">
        <title>Cart</title>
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


        <!-- Modal Search Start -->
        <div class="modal fade" id="searchModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-fullscreen">
                <div class="modal-content rounded-0">
                    <div class="modal-header">
                        <h5 class="modal-title" id="exampleModalLabel">Search by keyword</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body d-flex align-items-center">
                        <div class="input-group w-75 mx-auto d-flex">
                            <input type="search" class="form-control p-3" placeholder="keywords" aria-describedby="search-icon-1">
                            <span id="search-icon-1" class="input-group-text p-3"><i class="fa fa-search"></i></span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Modal Search End -->


        <!-- Single Page Header start -->
        <div class="container-fluid page-header py-5">
            <h1 class="text-center text-white display-6">Cart</h1>
        </div>
        <!-- Single Page Header End -->

        <!-- Cart Page Start -->
        <div class="container-fluid py-5">
            <div class="container py-5">
                <div class="table-responsive">
                    <table class="table">
                        <thead>
                            <tr>
                                <th scope="col">Product</th>
                                <th scope="col">Name</th>
                                <th scope="col">Price (RM)</th>
                                <th scope="col">Quantity</th>
                                <th scope="col">Total</th>
                                <th scope="col">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% String prodId = ""; %>
                            <% int rowNum = 0; %>
                            <% for(Product products : productList){ 
                             System.out.println(products.toString());
                            prodId = products.getProdId(); 
                            %>
                            <tr>
                                <input hidden value="<%= products.getProdId() %>">
                                <input hidden id="cartId" value="<%= cartId %>">
                                <th scope="row">
                                    <% if (products.getProdPic() == null) { %>
                                    <img class="profile-image" src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_-Ss-poGbiYUaFQVFP_0ZB27I2zFkClPuDgh2akMzMg&s" alt="Default Product Image" style="width: 60px; height: 60px">
                                    <% } else { %>
                                    <img src="data:image/png;base64, <%= products.getProdPicBase64() %>" style="width: 60px; height: 60px">
                                    <% } %>
                                </th>
                                <td>
                                    <p class="mb-0 mt-4"><%= products.getProdName() %></p>
                                </td>
                                <td>
                                    <p class="mb-0 mt-4"><%= String.format("%.2f", products.getProdPrice()) %></p>
                                </td>
                                <td>
                                    <div class="input-group quantity mt-4" style="width: 100px;">
                                        <div class="input-group-btn">
                                            <button class="btn btn-sm btn-minus rounded-circle bg-light border" onclick="adjustQuantity('<%= products.getProdId() %>')">
                                                <i class="fa fa-minus"></i>
                                            </button>
                                        </div>
                                        <input id="quantityInput_<%= products.getProdId() %>" type="text" class="form-control form-control-sm text-center border-0 qtyInput" value="<%= cartItemList.get(rowNum).getQty()%>">
                                        <div class="input-group-btn">
                                            <button class="btn btn-sm btn-plus rounded-circle bg-light border" onclick="adjustQuantity('<%= products.getProdId() %>')">
                                                <i class="fa fa-plus"></i>
                                            </button>
                                        </div>
                                    </div>
                                </td>

                                <td><p class="mb-0 mt-4 subtotal" id="subtotal_<%= products.getProdId() %>"><%= String.format("%.2f", cartItemList.get(rowNum).getSubtotal() )%></p></td>

                                <td>
                                    <a class="btn btn-md rounded-circle bg-light border mt-4" 
                                    onclick="return confirmDelete('<%= products.getProdId() %>','<%= cartId %>','<%= products.getProdName() %>');">
                                        <i class="fa fa-times text-danger"></i>
                                    </a>
                                    <a class="btn btn-md bg-light border mt-4" type="button" 
                                        onclick="return updateCart('<%= prodId %>','<%= cartId %>')">Update Quantity
                                    </a>
                                </td>
                            </tr>
                            <% rowNum++; }%>
                        </tbody>
                    </table>
                        <div class="mt-5">
                            <form action="../UpdateCartProduct" method="post">
                                <input name="couponCodeInput" type="text" class="border-0 border-bottom rounded me-5 py-3 mb-4" placeholder="Coupon Code">
                                <button id="applyCouponBtn" class="btn border-secondary rounded-pill px-4 py-3 text-primary" type="submit">Apply Coupon</button>
                                <% if (session.getAttribute("couponCodeError") != null) { %>
                                    <p style="color:red;" class="error-message"><%= session.getAttribute("couponCodeError") %></p>
                                <% } %>
                            </form>
                        </div>

                </div>

                <div class="row g-4 justify-content-end">
                    <div class="col-8"></div>
                    <div class="col-sm-8 col-md-7 col-lg-6 col-xl-4">
                        <div class="bg-light rounded">
                           <div class="p-4">
                            <h1 class="display-6 mb-4">Cart <span class="fw-normal">Total</span></h1>
                            <div class="d-flex justify-content-between mb-4">
                                <h5 class="mb-0 me-4">Subtotal:</h5>
                                <p class="mb-0">RM <%= String.format("%.2f", totalSubtotal )%></p>
                            </div>
                            <% if(discountApplied!=null && discountApplied) { %>
                                <div class="d-flex justify-content-between mb-4">
                                    <h5 class="mb-0 me-4">Discount Applied (10%):</h5>
                                    <p class="mb-0">RM <%= String.format("%.2f", discountedAmount )%></p>
                                </div>
                            <% } %>
                            <% if(totalSubtotal < 150) { %>
                                <div class="d-flex justify-content-between">
                                    <h5 class="mb-0 me-4">Shipping</h5>
                                    <div class="">
                                        <p class="mb-0">Flat rate: RM 25.00</p>
                                    </div>
                                </div>
                            <% } %>
                        </div>
                        <div class="py-4 mb-4 border-top border-bottom d-flex justify-content-between">
                            <%
                                double totalPrice;
                                if (discountApplied != null && discountApplied) {
                                    totalPrice = totalSubtotal - discountedAmount + (totalSubtotal < 150 ? 25.00 : 0);
                                } else {
                                    totalPrice = totalSubtotal + (totalSubtotal < 150 ? 25.00 : 0);
                                }
                                session.setAttribute("totalPrice", totalPrice);
                            %>
                            <h5 class="mb-0 ps-4 me-4">Total</h5>
                            <p class="mb-0 pe-4">RM <%= String.format("%.2f", totalPrice)%></p>
                        </div>

                            <% if (totalSubtotal == 0.00){ %>
                            <a href="" class="btn border-secondary rounded-pill px-4 py-3 text-primary text-uppercase mb-4 ms-4" type="button">Proceed Checkout</a>
                            <% } else { %>
                            <a href="../checkout" class="btn border-secondary rounded-pill px-4 py-3 text-primary text-uppercase mb-4 ms-4" type="button">Proceed Checkout</a>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Cart Page End -->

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
        <script>
            function confirmDelete(prodId, cartId, prodName) {
                console.log(prodId, cartId, prodName);
                var message = "Are you sure you want to delete product " + prodName + " from cart ?";
                if (confirm(message)) {
                  window.location.href = "../DeleteCartProduct?prodId=" + prodId + "&cartId=" + cartId;
                  return true;
                } else {
                  return false; 
                }
              }
              
            function updateCart(prodId, cartId) {
                var quantityInputId = "quantityInput_" + prodId;
                var quantity = document.getElementById(quantityInputId).value;
                console.log(prodId, quantity);
                window.location.href = "../UpdateCartProduct?&prodId=" + prodId + "&cartId=" + cartId + "&qty=" + quantity;
                return true;
            }
            
            function adjustQuantity(prodId, delta) {
                var quantityInput = document.getElementById("quantityInput_" + prodId);
                var currentQty = parseInt(quantityInput.value);
                var newQty = currentQty + delta;

                if (newQty >= 0) { 
                    quantityInput.value = newQty;
                } else {
                }
            }

        </script>
        <%
            session.removeAttribute("discountApplied");
            session.removeAttribute("couponCodeError");
        %>
        <!-- Template Javascript -->
        <script src="js/main.js"></script>
       
    </body>

</html>