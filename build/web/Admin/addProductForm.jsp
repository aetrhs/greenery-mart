<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page  import="Model.Category" %>
<%
  List<Category> categoryList = (List)session.getAttribute("categoryList");
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Add Product</title>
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
        <h1>Add New Products</h1>
        <form method="POST" action="${pageContext.request.contextPath}/AddProduct" enctype="multipart/form-data">
            <table>
                <tr>
                    <td><label for="name">Product ID:</label></td>
                    <td>
                        <input type="text" name="prodId" id="prodId"required>
                        <% if (session.getAttribute("prodIdError") != null) { %>
                        <p style="color:red;" class="error-message"><%= session.getAttribute("prodIdError") %></p>
                        <% } %>
                    </td>

                </tr>
                <tr>
                    <td><label for="name">Product Name:</label></td>
                    <td>
                        <input type="text" name="prodName" id="prodName"required> 
                        <% if (session.getAttribute("prodNameError") != null) { %>
                        <p style="color:red;" class="error-message"><%= session.getAttribute("prodNameError") %></p>
                        <% } %>
                    </td>

                </tr>
                <tr>
                    <td><label>Product Description</label></td>
                    <td>
                    <input type="text" name="prodDesc" id="prodDesc" required> 
                    <% if (session.getAttribute("prodDescError") != null) { %>
                    <p style="color:red;" class="error-message"><%= session.getAttribute("prodDescError") %></p>
                    <% } %>
                    </td>
                </tr>
                <tr>
                    <td><label>Product Price:</label></td>
                    <td>
                        <input type="number" step="0.01" name="prodPrice" id="prodPrice" required>
                        <% if (session.getAttribute("prodPriceError") != null) { %>
                            <p style="color:red;" class="error-message"><%= session.getAttribute("prodPriceError") %></p>
                        <% } %>
                    </td>
                </tr>


                <tr>
                    <td><label>Product Picture:</label></td>
                    <td><input type="file" name="prodPic" id="prodPic" accept="image/*">
                        <% if (session.getAttribute("prodPicError") != null) { %>
                        <p style="color:red;" class="error-message"><%= session.getAttribute("prodPicError") %></p>
                        <% } %>
                    </td>
                </tr>
                <tr>
                    <td><label>Product Quantity: </label></td>
                    <td>
                        <input type="number" name="prodQty" id="prodQty" required>
                        <% if (session.getAttribute("prodQtyError") != null) { %>
                            <p style="color:red;" class="error-message"><%= session.getAttribute("prodQtyError") %></p>
                        <% } %>
                    </td>
                </tr>

                <tr>
                    <td><label>Select Category for Product</label></td>
                    <td><select name="catId" required>
                            <% for (Category category: categoryList){%>
                            <% if (category.getCatStatus().equals("AVAILABLE")) { %>
                            <option value="<%=category.getCatId()%>">
                                <%=category.getCatName()%>
                                <%}%>
                                <%}%>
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
                session.removeAttribute("prodIdValue");
                session.removeAttribute("prodNameValue");
                session.removeAttribute("prodDescValue");
                session.removeAttribute("prodPriceDouble");
                session.removeAttribute("prodPicValue");
                session.removeAttribute("prodIdError");
                session.removeAttribute("prodNameError");
                session.removeAttribute("prodDescError");
                session.removeAttribute("prodPriceError");
                session.removeAttribute("prodPicError");
                session.removeAttribute("prodQtyError");
                session.removeAttribute("catIdError");
                session.removeAttribute("error");
                
            %>
            <input type="button" value="Back" onclick="history.back()" style="background-color: red;">
            <input type="submit" value="Add Product" name="submit">

        </form>
    </body>
</html>
