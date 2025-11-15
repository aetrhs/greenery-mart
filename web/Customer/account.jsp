<%-- 
    Document   : account
    Created on : 26 Apr 2024, 6:42:51 pm
    Author     : User
--%>

<jsp:useBean id="customerLogin" scope="session" class="Model.Customer" />
<%@page import="Model.Customer, Model.PaymentMade, java.util.*, java.text.SimpleDateFormat" %>

<%
    List<PaymentMade> orderHistory = (List<PaymentMade>) session.getAttribute("orderHistory");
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

    <body class="app">

        <%@ include file="header.jsp"%>

        <!-- Single Page Header start -->
        <div class="container-fluid page-header py-5">
            <h1 class="text-center text-white display-6">My Account</h1>
        </div>
        <!-- Single Page Header End -->

        <div class="container-fluid contact py-5">

            <div class="app-content pt-3 p-md-3 p-lg-4">
                <div id="successMessage" class="alert alert-success alert-dismissible fade show" role="alert" style="display:none;">
                    <strong>${sessionScope.successMessage}</strong>
                </div>

                <div class="container-xl">
                    <div class="row gy-4">
                        <div class="col-12 ">
                            <div class="app-card app-card-account shadow-sm d-flex flex-column align-items-start">
                                <div class="app-card-header p-3 border-bottom-0">
                                    <div class="row align-items-center gx-3">
                                        <div class="col-auto">
                                            <div class="app-icon-holder">
                                                <svg width="2em" height="2em" viewBox="0 0 25 25" class="bi bi-person" fill="currentColor" xmlns="http://www.w3.org/2000/svg">
                                                <path fill-rule="evenodd" d="M10 5a2 2 0 1 1-4 0 2 2 0 0 1 4 0zM8 8a3 3 0 1 0 0-6 3 3 0 0 0 0 6zm6 5c0 1-1 1-1 1H3s-1 0-1-1 1-4 6-4 6 3 6 4zm-1-.004c-.001-.246-.154-.986-.832-1.664C11.516 10.68 10.289 10 8 10c-2.29 0-3.516.68-4.168 1.332-.678.678-.83 1.418-.832 1.664h10z"/>
                                                </svg>
                                            </div><!--//icon-holder-->

                                        </div><!--//col-->
                                        <div class="col-auto">
                                            <h4 class="app-card-title">Account Settings</h4>
                                        </div><!--//col-->
                                    </div><!--//row-->
                                </div><!--//app-card-header-->
                                <div class="app-card-body px-4 w-100">

                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">
                                            <div class="col-auto">
                                                <div class="item-label"><strong>Email</strong></div>
                                                <div class="item-data">${customerLogin.custEmail}</div>
                                            </div><!--//col-->
                                        </div><!--//row-->
                                    </div><!--//item-->
                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">
                                            <div class="col-auto">
                                                <div class="item-label"><strong>Name</strong></div>
                                                <div class="item-data">${customerLogin.custName}</div>
                                            </div><!--//col-->
                                        </div><!--//row-->
                                    </div><!--//item-->
                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">
                                            <form method="post" action="<%=request.getContextPath()%>/account" enctype="multipart/form-data" style="display:flex;">
                                                <div class="col-auto">                                                    
                                                    <div class="item-label"><strong>Phone Number</strong></div>
                                                    <div class="item-data">
                                                        <input type="hidden" name="custEmail" value="${customerLogin.custEmail}">
                                                        <input type="text" name="cust-phone" id="phone" value="${customerLogin.custPhone}" style="width: fit-content;">
                                                    </div>
                                                    <span id="phoneError" class="invalid-feedback" style="display: none;">Please enter a valid phone number in the format 01X-XXX-XXXX.</span>
                                                </div><!--//col-->
                                                <div class="col text-end" style="align-content:center;">
                                                    <button type="submit" id="submit-phone-btn" class="btn-sm app-btn-secondary">Change</button>
                                                </div><!--//col-->
                                            </form>
                                        </div><!--//row-->
                                    </div><!--//item-->
                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">
                                            <form method="post" action="<%=request.getContextPath()%>/account" enctype="multipart/form-data" style="display:flex;">
                                                <div class="col-auto">                                                    
                                                    <div class="item-label"><strong>Address</strong></div>
                                                    <div class="item-data">
                                                        <input type="hidden" name="custEmail" value="${customerLogin.custEmail}">
                                                        <input type="text" name="cust-address" id="address" value="${customerLogin.custAddress}" style="width: 350%;">
                                                    </div>
                                                </div><!--//col-->
                                                <div class="col text-end" style="align-content:center;">
                                                    <button type="submit" id="submit-phone-btn" class="btn-sm app-btn-secondary">Change</button>
                                                </div><!--//col-->
                                            </form>
                                        </div><!--//row-->
                                    </div><!--//item-->
                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">
                                            <form method="post" action="<%=request.getContextPath()%>/account" enctype="multipart/form-data" style="display:flex;"> 
                                                <div class="col-auto">
                                                    <div class="item-label"><strong>Account Password</strong></div>
                                                    <div class="item-data">
                                                        <input type="hidden" name="custEmail" value="${customerLogin.custEmail}">
                                                        <label for="password">Password</label><br>
                                                        <input type="password" name="cust-password" id="password" value="${customerLogin.custPw}" oninput="togglePasswordError()"><br>
                                                        <label for="confirmPassword">Confirm Password</label><br>
                                                        <input type="password" name="cust-confirmPassword" id="confirmPassword" value="${customerLogin.custPw}" oninput="togglePasswordError()"><br>                                                        
                                                    </div>
                                                    <ul id="passwordError" style="color: red;"></ul>
                                                </div><!--//col-->
                                                <div class="col text-end" style="align-content:center;">
                                                    <button type="submit" id="submit-pw-btn" class="btn-sm app-btn-secondary">Change</button>
                                                </div><!--//col-->
                                            </form>
                                        </div><!--//row-->
                                    </div><!--//item-->
                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">
                                            <form method="post" action="<%=request.getContextPath()%>/customerDeleteAccount" onsubmit="return confirmDelete()" style="display:flex;"> 
                                                <div class="col-auto">
                                                    <div class="item-label"><strong>Delete Account</strong></div>
                                                    <div class="item-data">
                                                        <input type="hidden" name="custEmail" value="${customerLogin.custEmail}">                                                                                                  
                                                    </div>
                                                </div><!--//col-->
                                                <div class="col text-end" style="align-content:center;">
                                                    <button type="submit" id="delete-account-btn" class="btn-sm app-btn-secondary" style="background-color: red">Delete</button>
                                                </div><!--//col-->
                                            </form>
                                        </div><!--//row-->
                                    </div><!--//item-->
                                </div><!--//app-card-body-->
                            </div><!--//app-card-->
                        </div><!--//col-->
                    </div><!--//row-->

                </div><!--//container-fluid-->
            </div><!--//app-content-->

            <div class="app-content pt-3 p-md-3 p-lg-4">
                <div class="container-xl">

                    <div class="row gy-4">
                        <div class="col-12 ">
                            <div class="app-card app-card-account shadow-sm d-flex flex-column align-items-start">
                                <div class="app-card-header p-3 border-bottom-0">
                                    <div class="row align-items-center gx-3">
                                        <div class="col-auto">
                                            <div class="app-icon-holder">
                                                <svg xmlns="http://www.w3.org/2000/svg" width="25" height="25" fill="currentColor" class="bi bi-card-list" viewBox="0 0 25 25">
                                                <path d="M14.5 3a.5.5 0 0 1 .5.5v9a.5.5 0 0 1-.5.5h-13a.5.5 0 0 1-.5-.5v-9a.5.5 0 0 1 .5-.5zm-13-1A1.5 1.5 0 0 0 0 3.5v9A1.5 1.5 0 0 0 1.5 14h13a1.5 1.5 0 0 0 1.5-1.5v-9A1.5 1.5 0 0 0 14.5 2z"/>
                                                <path d="M5 8a.5.5 0 0 1 .5-.5h7a.5.5 0 0 1 0 1h-7A.5.5 0 0 1 5 8m0-2.5a.5.5 0 0 1 .5-.5h7a.5.5 0 0 1 0 1h-7a.5.5 0 0 1-.5-.5m0 5a.5.5 0 0 1 .5-.5h7a.5.5 0 0 1 0 1h-7a.5.5 0 0 1-.5-.5m-1-5a.5.5 0 1 1-1 0 .5.5 0 0 1 1 0M4 8a.5.5 0 1 1-1 0 .5.5 0 0 1 1 0m0 2.5a.5.5 0 1 1-1 0 .5.5 0 0 1 1 0"/>
                                                </svg>
                                            </div><!--//icon-holder-->
                                        </div><!--//col-->
                                        <div class="col-auto">
                                            <h4 class="app-card-title">Order History</h4>
                                        </div><!--//col-->
                                    </div><!--//row-->
                                </div><!--//app-card-header-->
                                <div class="app-card-body px-4 w-100">
                                    <table class="table app-table-hover mb-0 text-left">
                                        <thead>
                                            <tr>
                                                <th class="cell">No</th>
                                                <th class="cell">Order ID</th>
                                                <th class="cell">Order Date</th>
                                                <th class="cell">Order Time</th>
                                                <th class="cell">Amount Paid</th>
                                                <th class="cell">Order Status</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% int rowNum = 1; %>
                                            <% for (PaymentMade orders : orderHistory) { %>
                                            <tr>
                                                <td class="cell"><%= rowNum++ %></td>
                                                <td class="cell"><%= orders.getOrderId() %></td>
                                                <td class="cell"><%= orders.getPaymentDate() %></td>
                                                <td class="cell"><%= orders.getPaymentTime() %></td>
                                                <td class="cell"><%= String.format("%.2f", orders.getTotalPrice()) %></td>
                                                <td class="cell"><%= orders.getDeliveryStatus() %></td>
                                            </tr>
                                            <% } %>
                                        </tbody>
                                    </table>                                    
                                </div><!--//app-card-body-->
                            </div><!--//app-card-->
                        </div><!--//col-->
                    </div><!--//row-->

                </div><!--//container-fluid-->                
            </div><!--//app-content-->
        </div><!--//app-wrapper-->

        <!-- Footer Start -->
        <%@ include file="footer.jsp" %>
        <!-- Footer End -->        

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

            document.getElementById('phone').addEventListener('input', function () {
                var phoneInput = this.value;
                var phonePattern = /^(01[0-9])-([0-9]{3})-([0-9]{4})$/;
                var isValidPhone = phonePattern.test(phoneInput);

                var phoneError = document.getElementById('phoneError');
                if (isValidPhone) {
                    phoneError.style.display = 'none';
                    document.getElementById('submit-phone-btn').disabled = false;
                } else {
                    phoneError.style.display = 'block';
                    document.getElementById('submit-phone-btn').disabled = true;
                }
            });

            document.addEventListener('input', function () {
                var passwordInput = document.getElementById('password').value;
                var confirmPasswordInput = document.getElementById('confirmPassword').value;
                var passwordError = document.getElementById('passwordError');
                var isValidPassword = true;

                passwordError.innerHTML = '';

                if (passwordInput.length < 8) {
                    addErrorMessage(passwordError, 'Password must contain at least 8 characters');
                    isValidPassword = false;
                }

                var complexityRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*()_+}{"':;?/>.<,])(?=.*[a-zA-Z]).{8,}$/;
                if (!complexityRegex.test(passwordInput)) {
                    addErrorMessage(passwordError, 'Password must contain at least one uppercase letter, one lowercase letter, one number, and one symbol');
                    isValidPassword = false;
                }

                if (passwordInput !== confirmPasswordInput && confirmPasswordInput !== passwordInput) {
                    addErrorMessage(passwordError, 'Passwords do not match');
                    isValidPassword = false;
                }

                var submitButton = document.getElementById('submit-pw-btn');
                submitButton.disabled = !isValidPassword;
            });

            function addErrorMessage(container, message) {
                var errorMessage = document.createElement('li');
                errorMessage.textContent = message;
                container.appendChild(errorMessage);
            }


            function confirmDelete() {
            return confirm("We are so sorry to lose you. Are you sure you want to delete your account?");
            }

        </script>

    </body>
</html>
