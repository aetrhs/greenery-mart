<%-- 
    Document   : header
    Created on : 19 Apr 2024, 12:22:00 PM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <div class="container-fluid fixed-top">
        <div class="container topbar bg-primary d-none d-lg-block">
            <div class="d-flex justify-content-between">
                <div class="top-info ps-2">
                    <small class="me-3"><i class="fas fa-map-marker-alt me-2 text-secondary"></i> <a href="#" class="text-white"><%= application.getInitParameter("footerAddress") %></a></small>
                    <small class="me-3"><i class="fas fa-envelope me-2 text-secondary"></i><a href="#" class="text-white"><%= application.getInitParameter("footerEmail") %></a></small>
                </div>
            </div>
        </div>
        <div class="container px-0">
            <nav class="navbar navbar-light bg-white navbar-expand-xl">
                <a href="../homePage" class="navbar-brand"><h1 class="text-primary display-6"><%= application.getInitParameter("title") %></h1></a>
                <button class="navbar-toggler py-2 px-3" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                    <span class="fa fa-bars text-primary"></span>
                </button>
                <div class="collapse navbar-collapse bg-white" id="navbarCollapse">
                    <div class="navbar-nav mx-auto">
                        <a href="../homePage" class="nav-item nav-link">Home</a>
                        <a href="../customerViewProduct" class="nav-item nav-link">Products</a>                        
                    </div>
                    <div class="d-flex m-3 me-0">
                        <%  if (session.getAttribute("customerLogin") != null){ %>
                        <a href="../displayCartItems" class="position-relative me-4 my-auto">
                            <i class="fa fa-shopping-bag fa-2x"></i>                            
                        </a>
                        <% } else { %>
                        <a href="../signup.jsp" class="position-relative me-4 my-auto">
                            <i class="fa fa-shopping-bag fa-2x"></i>                            
                        </a>
                        <% } %>

                        <%  if (session.getAttribute("customerLogin") != null){ %>
                        <a href="../displayOrderHistory" class="position-relative me-4 my-auto">
                            <i class="fas fa-user fa-2x"></i>
                        </a>
                        <% } else { %>
                        <a href="../signup.jsp" class="position-relative me-4 my-auto">
                            <i class="fas fa-user fa-2x"></i>
                        </a>
                        <% } %>
                        <a href="../logout" class="my-auto">
                            <i class="fa fa-sign-out-alt fa-2x"></i>
                        </a>
                    </div>
                </div>
            </nav>
        </div>
    </div>
</html>