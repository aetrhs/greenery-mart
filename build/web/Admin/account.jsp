<%-- 
    Document   : account.jsp
    Created on : 8 Apr 2024, 12:50:38 pm
    Author     : User
--%>

<jsp:useBean id="employeeLogin" scope="session" class="Model.Employee" />
<%@page import="Model.Employee, java.util.*" %>
<!DOCTYPE html>
<html lang="en"> 
    <head>
        <title>Account Settings</title>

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
        <%@ include file="navbar.jsp"%>

        <div class="app-wrapper">

            <div class="app-content pt-3 p-md-3 p-lg-4">
                <div id="successMessage" class="alert alert-success alert-dismissible fade show" role="alert" style="display:none;">
                    <strong>${sessionScope.successMessage}</strong>
                </div>
                <div class="container-xl">

                    <h1 class="app-page-title">Account Settings</h1>

                    <div class="row gy-4">
                        <div class="col-12 ">
                            <div class="app-card app-card-account shadow-sm d-flex flex-column align-items-start">
                                <div class="app-card-header p-3 border-bottom-0">
                                    <div class="row align-items-center gx-3">
                                        <div class="col-auto">
                                            <div class="app-icon-holder">
                                                <svg width="1em" height="1em" viewBox="0 0 16 16" class="bi bi-person" fill="currentColor" xmlns="http://www.w3.org/2000/svg">
                                                <path fill-rule="evenodd" d="M10 5a2 2 0 1 1-4 0 2 2 0 0 1 4 0zM8 8a3 3 0 1 0 0-6 3 3 0 0 0 0 6zm6 5c0 1-1 1-1 1H3s-1 0-1-1 1-4 6-4 6 3 6 4zm-1-.004c-.001-.246-.154-.986-.832-1.664C11.516 10.68 10.289 10 8 10c-2.29 0-3.516.68-4.168 1.332-.678.678-.83 1.418-.832 1.664h10z"/>
                                                </svg>
                                            </div><!--//icon-holder-->

                                        </div><!--//col-->
                                        <div class="col-auto">
                                            <h4 class="app-card-title">Profile</h4>
                                        </div><!--//col-->
                                    </div><!--//row-->
                                </div><!--//app-card-header-->
                                <div class="app-card-body px-4 w-100">

                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">
                                            <form method="post" action="../account" enctype="multipart/form-data" style="display:flex;">
                                                <div class="col-auto">
                                                    <div class="item-label mb-2"><strong>Profile Picture</strong></div>
                                                    <input type="hidden" name="empId" value="${employeeLogin.empId}">
                                                    <% if (employeeLogin.getEmpPic() == null) { %>
                                                    <div class="item-data"><img class="profile-image" src="assets/images/default-profile-photo.jpg" alt="Default Profile Image" style="width: 80px; height: 80px;"></div>
                                                        <% } else { %>
                                                    <div class="item-data"><img class="profile-image" src="data:image/png;base64, <%= employeeLogin.getEmpPicBase64() %>" alt="" style="width: 80px; height: 80px;"></div>
                                                        <% } %>
                                                    <input type="file" id="profile-pic" name="profile-pic" style="
                                                           width: 250px;
                                                           /* height: 30px; */
                                                           margin-top: 10px;
                                                           max-width: 100%;
                                                           color: #444;
                                                           padding: 5px;
                                                           background: #fff;
                                                           border-radius: 3px;
                                                           border: 1px solid;
                                                           /* line-height: 13px; */
                                                           font-size: smaller;">
                                                </div><!--//col-->
                                                <div class="col text-end" style="align-content:center;">                                                    
                                                    <button type="submit" id="submit-email-btn" class="btn-sm app-btn-secondary">Change</button>
                                                </div><!--//col-->
                                            </form>
                                        </div><!--//row-->
                                    </div><!--//item-->
                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">
                                            <div class="col-auto">
                                                <div class="item-label"><strong>ID</strong></div>
                                                <div class="item-data">${employeeLogin.empId}</div>
                                            </div><!--//col-->
                                        </div><!--//row-->
                                    </div><!--//item-->
                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">
                                            <div class="col-auto">
                                                <div class="item-label"><strong>Name</strong></div>
                                                <div class="item-data">${employeeLogin.empName}</div>
                                            </div><!--//col-->
                                        </div><!--//row-->
                                    </div><!--//item-->
                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">
                                            <div class="col-auto">
                                                <div class="item-label"><strong>Designation</strong></div>
                                                <div class="item-data">${employeeLogin.empRole}</div>
                                            </div><!--//col-->
                                        </div><!--//row-->
                                    </div><!--//item-->
                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">                                           
                                            <form method="post" action="<%=request.getContextPath()%>/account" enctype="multipart/form-data" style="display:flex;">
                                                <div class="col-auto">
                                                    <div class="item-label" for="email"><strong>Email</strong></div>
                                                    <div class="item-data">
                                                        <input type="hidden" name="empId" value="${employeeLogin.empId}">
                                                        <input type="text" name="email" id="email" value="${employeeLogin.empEmail}" style="width: fit-content;">                              
                                                    </div>
                                                    <span id="emailError" class="invalid-feedback" style="display: none;">Please enter a valid email address.</span>
                                                </div><!--//col-->
                                                <div class="col text-end" style="align-content:center;">
                                                    <button type="submit" id="submit-email-btn" class="btn-sm app-btn-secondary">Change</button>
                                                </div><!--//col-->
                                            </form>
                                        </div><!--//row-->
                                    </div><!--//item-->
                                    <div class="item border-bottom py-3">
                                        <div class="row justify-content-between align-items-center">
                                            <form method="post" action="<%=request.getContextPath()%>/account" enctype="multipart/form-data" style="display:flex;">
                                                <div class="col-auto">                                                    
                                                    <div class="item-label"><strong>Phone Number</strong></div>
                                                    <div class="item-data">
                                                        <input type="hidden" name="empId" value="${employeeLogin.empId}">
                                                        <input type="text" name="phone" id="phone" value="${employeeLogin.empPhone}" style="width: fit-content;">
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
                                                    <div class="item-label"><strong>Account Password</strong></div>
                                                    <div class="item-data">
                                                        <input type="hidden" name="empId" value="${employeeLogin.empId}">
                                                        <label for="password">Password</label><br>
                                                        <input type="password" name="password" id="password" value="${employeeLogin.empPw}" oninput="togglePasswordError()"><br>
                                                        <label for="confirmPassword">Confirm Password</label><br>
                                                        <input type="password" name="confirmPassword" id="confirmPassword" value="${employeeLogin.empPw}" oninput="togglePasswordError()"><br>                                                        
                                                    </div>
                                                    <ul id="passwordError" style="color: red;"></ul>
                                                </div><!--//col-->
                                                <div class="col text-end" style="align-content:center;">
                                                    <button type="submit" id="submit-pw-btn" class="btn-sm app-btn-secondary">Change</button>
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

            document.getElementById('email').addEventListener('input', function () {
                var emailInput = this.value;
                var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                var isValidEmail = emailPattern.test(emailInput);

                var emailError = document.getElementById('emailError');
                if (isValidEmail) {
                    emailError.style.display = 'none';
                    document.getElementById('submit-email-btn').disabled = false;
                } else {
                    emailError.style.display = 'block';
                    document.getElementById('submit-email-btn').disabled = true;
                }
            });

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
        </script>

    </body>
</html> 
