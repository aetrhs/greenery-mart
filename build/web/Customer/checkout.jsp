<%@page import="Model.Customer" %>
<%@page import="Model.Product" %>
<%@page import="Model.Checkout" %>
<%@page import="Model.CartItem" %>
<%@page import="java.util.*"%>
<%@page import="java.text.DecimalFormat"%>

<%
    List<Customer> custList = (List<Customer>) session.getAttribute("custList");
    List<Product> productList = (List)session.getAttribute("productList");
    List<CartItem> cartItemList = (List)session.getAttribute("cartItemList");
    System.out.println("Chackout.jsp");
    DecimalFormat df = new DecimalFormat("###.00");
    
   double total = 0;
   double subtotal = 0;
   double discount = 0;
   double shippingfee;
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
            <h1 class="text-center text-white display-6">Checkout</h1>
        </div>
        <!-- Single Page Header End -->


        <!-- Checkout Page Start -->
        <div class="container-fluid py-5">
            <div class="container py-5">
                <h1 class="mb-4">Billing details</h1>
                <form action="../processCheckout" method="post">
                    <div class="row g-5">
                        <div class="col-md-12 col-lg-6 col-xl-7">
                            <% for (Customer customers : custList){ %>
                            <div class="row">
                                <div class="col-md-12 col-lg-6">
                                    <div class="form-item w-100">
                                        <label class="form-label my-3">Name<sup>*</sup></label>
                                        <input type="text" class="form-control" id="custName" name="custName" value="<%= customers.getCustName() %>" readonly>
                                    </div>
                                </div>
                            </div>

                            <div class="form-item">
                                <label class="form-label my-3">Mobile<sup>*</sup></label>
                                <input type="tel" class="form-control" id="custPhone" name="custPhone" value="<%= customers.getCustPhone() %>" readonly>
                            </div>
                            <div class="form-item">
                                <label class="form-label my-3">Email Address<sup>*</sup></label>
                                <input type="email" class="form-control" id="custEmail" name="custEmail" value="<%= customers.getCustEmail() %>" readonly>
                            </div>
                            <div class="form-item">
                                <label class="form-label my-3">Address <sup>*</sup></label>
                                <textarea id="custAddress" name="custAddress" class="form-control" spellcheck="false" cols="30" rows="11"><%= customers.getCustAddress() %></textarea>
                            </div>
                            <div class="form-item">
                                <input type="hidden" name="custPw" id="custPw" value="<%= customers.getCustPw() %>">
                            </div>
                            <% }%>
                        </div>
                        <div class="col-md-12 col-lg-6 col-xl-5">
                            <div class="table-responsive">
                                <table class="table">
                                    <thead>
                                        <tr>
                                            <th scope="col">Products</th>
                                            <th scope="col">Name</th>
                                            <th scope="col">Price</th>
                                            <th scope="col">Quantity</th>
                                            <th scope="col">Total</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% int rowNum = 0; %>
                                        <% for(Product products : productList){ 
                                   System.out.println(products.toString());%>
                                        <tr>   
                                            <th scope="row">
                                                <div class="d-flex align-items-center mt-2">
                                                    <% if (products.getProdPic() == null) { %>
                                                    <img src="assets/images/default-product.jpg" alt="Default Product Image" class="img-fluid rounded-circle" style="width: 90px; height: 90px;">
                                                    <% } else { %>
                                                    <img src="data:image/png;base64, <%= products.getProdPicBase64() %>" class="img-fluid rounded-circle" style="width: 90px; height: 90px;" alt="">
                                                    <% } %>
                                                </div>
                                            </th>


                                            <td class="cell"><%= products.getProdName() %></td>    
                                            <td class="cell"><%= String.format("%.2f",products.getProdPrice()) %></td>

                                            <!-- Use CartItem Details-->
                                            <td class="cell"><%= cartItemList.get(rowNum).getQty() %></td>
                                            <% total = cartItemList.get(rowNum).getSubtotal().doubleValue(); %>
                                            <td class="cell"><%=  String.format("%.2f",total) %></td>
                                            <% 
                                               
                                                 subtotal += total;
                                              rowNum++; } %>


                                        </tr>
                                        <tr>
                                            <th scope="row">
                                            </th>
                                            <td class="py-5">
                                                <p class="mb-0 text-dark text-uppercase py-3">Subtotal</p>
                                            </td>
                                            <td class="py-5"></td>
                                            <td class="py-5"></td>
                                            <td class="py-5">
                                                <div class="py-3 border-bottom border-top">
                                                    <p class="mb-0 text-dark"><%= String.format("%.2f", subtotal) %></p>
                                                </div>
                                            </td>
                                           
                                        </tr>
                                         <%
                                    if(session.getAttribute("gotDiscount") != null && session.getAttribute("gotDiscount").equals("gotDiscount")){
                                            discount = subtotal*0.1; %>
                                            <tr>
                                            <th scope="row">
                                            </th>
                                            <td class="py-5">
                                                <p class="mb-0 text-dark text-uppercase py-3">Discount 10%</p>
                                            </td>
                                            <td class="py-5"></td>
                                            <td class="py-5"></td>
                                            <td class="py-5">
                                                <div class="py-3 border-bottom border-top">
                                                    <% String formattedNumber = df.format(discount); %>
                                                    <p class="mb-0 text-dark"><%= String.format("%.2f",discount) %></p>
                                                </div>
                                            </td>
                                           
                                        </tr>
                                            <% } %>
                                        
                                        <% if(subtotal-discount > 150 ){
                                            shippingfee = 0;
                                            }else{
                                            shippingfee = 25;
                                            }
                                        %>
                                        <tr>
                                            <th scope="row">
                                            </th>
                                            <td class="py-5">
                                                <p class="mb-0 text-dark text-uppercase py-3">Shipping Fee</p>
                                            </td>
                                            <td class="py-5"></td>
                                            <td class="py-5"></td>
                                            <td class="py-5">
                                                <div class="py-3 border-bottom border-top">
                                                    <p class="mb-0 text-dark"><%= String.format("%.2f",shippingfee)%></p>
                                                </div>
                                            </td>
                                        </tr>
                                        <tr>
                                            <th scope="row">
                                            </th>
                                            <td class="py-5">
                                                <p class="mb-0 text-dark text-uppercase py-3">TOTAL</p>
                                            </td>
                                            <td class="py-5"></td>
                                            <td class="py-5"></td>
                                            <td class="py-5">
                                                <div class="py-3 border-bottom border-top">
                                                    <p class="mb-0 text-dark"><%= String.format("%.2f", subtotal - discount + shippingfee)%></p>
                                                    <% session.setAttribute("totalPayment", subtotal - discount + shippingfee);%>
                                                </div>
                                            </td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="row g-4 text-center align-items-center justify-content-center border-bottom py-3">
                                <div class="col-12">
                                    <div class="form-check text-start my-3">
                                        <input type="radio" class="form-check-input bg-primary border-0" id="BANK TRANSFER" name="Payment" value="BANK TRANSFER" >
                                        <label class="form-check-label" for="BANK TRANSFER">Direct Bank Transfer</label>
                                    </div>
                                    <p class="text-start text-dark">Make your payment directly into our bank account. Please use your Order ID as the payment reference. Your order will not be shipped until the funds have cleared in our account.</p>
                                </div>
                            </div>
                            <div class="row g-4 text-center align-items-center justify-content-center border-bottom py-3">
                                <div class="col-12">
                                    <div class="form-check text-start my-3">
                                        <input type="radio" class="form-check-input bg-primary border-0" id="E-WALLET" name="Payment" value="E-WALLET">
                                        <label class="form-check-label" for="E-WALLET">E-Wallet</label>
                                    </div>
                                </div>
                            </div>
                            <div class="row g-4 text-center align-items-center justify-content-center border-bottom py-3">
                                <div class="col-12">
                                    <div class="form-check text-start my-3">
                                        <input type="radio" class="form-check-input bg-primary border-0" id="COD" name="Payment" value="COD" checked>
                                        <label class="form-check-label" for="COD" >Cash On Delivery</label>
                                    </div>
                                </div>
                            </div>
                            <div class="row g-4 text-center align-items-center justify-content-center border-bottom py-3">
                                <div class="col-12">
                                    <div class="form-check text-start my-3">
                                        <input type="radio" class="form-check-input bg-primary border-0" id="CARD" name="Payment" value="CARD">
                                        <label class="form-check-label" for="card">CARD</label>
                                    </div>
                                </div>
                            </div>
                            <div id="cardDetails" style="display: none;">
                                <div class="row g-4 border-bottom py-3">
                                    <div class="col-12" style="text-align: start">
                                        <label for="cardNumber">Card Number</label>
                                        <input type="number" id="cardNumber" name="cardNumber" min="400000000000" max="599999999999">
                                    </div>
                                </div>
                                <div class="row g-4 border-bottom py-3" style="text-align: start">
                                    <div class="col-12">
                                        <label for="cardType">Card Type</label>
                                        <select id="cardType" name="cardType">
                                            <option value="DEBIT">Debit</option>
                                            <option value="CREDIT">Credit</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="row g-4 border-bottom py-3" style="text-align: start">
                                    <div class="col-12">
                                        <label for="expiryDate">Expiry Date</label>
                                        <input type="date" id="expiryDate" name="expiryDate" placeholder="yyyy-mm-dd" >
                                    </div>
                                </div>
                                <div class="row g-4 py-3 border-bottom" style="text-align: start">
                                    <div class="col-12">
                                        <label for="cvv">CVV</label>
                                        <input type="number" id="cvv" name="cvv" min="100" max="999" >
                                    </div>
                                </div>                   
                            </div>


                            <div class="row g-4 text-center align-items-center justify-content-center pt-4">
                                <button type="submit" class="btn border-secondary py-3 px-4 text-uppercase w-100 text-primary">Place Order</button>
                            </div>

                        </div>
                    </div>
                </form>
            </div>
        </div>
        <!-- Checkout Page End -->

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
            document.getElementById('CARD').addEventListener('change', function () {
                var cardDetails = document.getElementById('cardDetails');

                if (this.checked) {
                    cardDetails.style.display = 'block';
                    document.getElementById('cardNumber').required = true;
                    document.getElementById('expiryDate').required = true;
                    document.getElementById('cvv').required = true;

                } else {
                    cardDetails.style.display = 'none';
                }
            });

            document.getElementById('BANK TRANSFER').addEventListener('change', function () {
                var cardDetails = document.getElementById('cardDetails');

                if (this.checked) {
                    cardDetails.style.display = 'none';
                    document.getElementById('cardNumber').required = false;
                    document.getElementById('expiryDate').required = false;
                    document.getElementById('cvv').required = false;

                }
            });

            document.getElementById('E-WALLET').addEventListener('change', function () {
                var cardDetails = document.getElementById('cardDetails');

                if (this.checked) {
                    cardDetails.style.display = 'none';
                    document.getElementById('cardNumber').required = false;
                    document.getElementById('expiryDate').required = false;
                    document.getElementById('cvv').required = false;

                }
            });

            document.getElementById('COD').addEventListener('change', function () {
                var cardDetails = document.getElementById('cardDetails');

                if (this.checked) {
                    cardDetails.style.display = 'none';
                    document.getElementById('cardNumber').required = false;
                    document.getElementById('expiryDate').required = false;
                    document.getElementById('cvv').required = false;

                }
            });
            
           <% session.removeAttribute("gotDiscount"); %>
        </script>
    </body>

</html>