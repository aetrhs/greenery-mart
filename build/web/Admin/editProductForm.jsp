<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page  import="Model.Category" %>
<%
  List<Category> categoryList = (List)session.getAttribute("categoryList");
%>
<%@ page import="Model.Product" %>
<%@ page import="Model.ProductService" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Product</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <style>
            body {
                font-family: Arial, sans-serif;
            }
            h1 {
                text-align: center;
            }
            form {
                width: 500px;
                margin: 0 auto;
                padding: 20px;
                border: 1px solid #ccc;
                border-radius: 5px;
                background-color: #f9f9f9;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                margin-bottom: 20px;
            }
            td {
                padding: 10px;
            }
            input[type=text],
            input[type=email],
            input[type=number],
            input[type=password],
            input[type=file],
            select {
                width: 100%;
                padding: 12px 20px;
                margin: 8px 0;
                box-sizing: border-box;
                border: 2px solid #ccc;
                border-radius: 4px;
                background-color: #fff;
                font-size: 16px;
            }
            input[type=button],
            input[type=submit] {
                background-color: #4CAF50;
                color: #fff;
                padding: 12px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                font-size: 16px;
            }
            input[type=button]:hover,
            input[type=submit]:hover {
                background-color: #3e8e41;
            }
        </style>
    </head>
    <body>
        <%
            List<Product> productList = (List<Product>) session.getAttribute("productList");
            if (productList == null) {
                out.println("Error: Product list is not available.");
                return;
            }
            String prodId = request.getParameter("prodId");
            Product product = null;
            for (Product products : productList) {
                if (products.getProdId().equals(prodId)) {
                    product = products;
                    break;
                }
            }
            if (product != null) {
            
        %>

        <h1>Edit Product Details</h1>
        <form method="POST" action="${pageContext.request.contextPath}/EditProduct" enctype="multipart/form-data">
            <table>
                <tr>
                    <td><label for="name">Product ID:</label></td>
                    <td><input type="text" name="prodId" id="prodId" value="<%=product.getProdId()%>" style="background-color:lightblue;" readonly></td>
                </tr>
                <tr>
                    <td><label for="name">Product Name:</label></td>
                    <td>
                        <input type="text" name="prodName" id="prodName" value="<%=product.getProdName()%>">
                        <% if (session.getAttribute("prodNameError") != null) { %>
                        <p style="color:red;" class="error-message"><%= session.getAttribute("prodNameError") %></p>
                        <% } %>
                    </td>
                    
                </tr>
                <tr>
                    <td><label>Product Description</label></td>
                    <td>
                        <input type="text" name="prodDesc" id="prodDesc"value="<%=product.getProdDesc()%>">
                        <% if (session.getAttribute("prodDescError") != null) { %>
                        <p style="color:red;" class="error-message"><%= session.getAttribute("prodDescError") %></p>
                        <% } %>
                    </td>
                </tr>
                <tr>
                    <td><label >Product Price:</label></td>
                    <td>
                        <input type="number" step="0.01" name="prodPrice" id="prodPrice" value="<%=product.getProdPrice()%>">
                        <% if (session.getAttribute("prodPriceError") != null) { %>
                        <p style="color:red;" class="error-message"><%= session.getAttribute("prodPriceError") %></p>
                        <% } %>
                    </td>
                </tr>
                <tr>
                    <td><label>Current Product Picture:</label></td>
                    <td>
                        <% if (product.getProdPic() == null) { %>
                        <img class="profile-image" src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_-Ss-poGbiYUaFQVFP_0ZB27I2zFkClPuDgh2akMzMg&s" alt="Default Product Image" style="width: 100px; height: 100px">
                        <% } else { %>
                        <img src="data:image/png;base64, <%= product.getProdPicBase64() %>" alt="Product Picture" style="width: 100px; height: 100px">
                        <% } %>
                    </td>
                </tr>
                <tr>
                    <td><label>Update Product Picture:</label></td>
                    <td><input type="file" name="prodPic" id="prodPic" accept="image/*"></td>
                </tr>

                <tr>
                    <td><label>Product Quantity: </label></td>
                    <td>
                        <input type="number" name="prodQty" id="prodQty" value="<%=product.getProdQty()%>">
                        <% if (session.getAttribute("prodQtyError") != null) { %>
                        <p style="color:red;" class="error-message"><%= session.getAttribute("prodQtyError") %></p>
                        <% } %>
                    </td>
                </tr>
                <tr>
                    <td><label>Select Category for Product</label></td>
                    <td>
                        <select name="catId">
                            <% for (Category category : categoryList) { %>
                            <% if (category.getCatStatus().equals("AVAILABLE")) { %>
                            <% if (product.getCatId() != null && product.getCatId().getCatId().equals(category.getCatId())) { %>
                            <option value="<%= category.getCatId() %>" selected>
                                <%= category.getCatName() %>
                            </option>
                            <% } else { %>
                            <option value="<%= category.getCatId() %>">
                                <%= category.getCatName() %>
                            </option>
                            <% } %>
                            <% } %>
                            <% } %>
                        </select>
                        <% if (session.getAttribute("catIdError") != null) { %>
                        <p style="color:red;" class="error-message"><%= session.getAttribute("catIdError") %></p>
                        <% } %>
                        <br>
                    </td>
                </tr>
            </table>
            <% if (session.getAttribute("error") != null) { %>
            <p class="error-message"><%= session.getAttribute("error") %></p>
            
            <% } %>
            <%
                session.removeAttribute("prodNameError");
                session.removeAttribute("prodDescError");
                session.removeAttribute("prodPriceError");
                session.removeAttribute("prodQtyError");
                session.removeAttribute("catIdError");
                session.removeAttribute("error");
                
            %>
            <input type="button" value="Back" onclick="history.back()" style="background-color: red;">
            <input type="submit" value="Submit Changes" name="submit">

        </form>
        <%} else {%>
        Product with ID <%= prodId %> not found
        <%}%>

    </body>
</html>
