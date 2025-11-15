<%@page import="Model.Category" %>
<%@page import="Model.CategoryService" %>
<%@page import="java.util.*"%>
<%--<jsp:useBean id="category" scope="session" class="model.Category" />--%>

<html>
    <head>
        <title>Add New Category</title>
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
        <h1>Add New Category</h1>
        <form action="${pageContext.request.contextPath}/AddCategory" method="POST" >
            <table>
            <tr>
                <td><label for="catId">Category ID:</label></td>
                <td>
                    <input type="text" name="catId" id="catId" >
                    <% if (session.getAttribute("catIdError") != null) { %>
                        <p style="color:red;" class="error-message"><%= session.getAttribute("catIdError") %></p>
                    <% } %>
                </td>
            </tr>
            <tr>
                <td><label for="catName">Category Name:</label></td>
                <td>
                    <input type="text" name="catName" id="catName">
                    <% if (session.getAttribute("catNameError") != null) { %>
                        <p style="color:red;" class="error-message"><%= session.getAttribute("catNameError") %></p>
                    <% } %>
                </td>
            </tr>
        </table>
        <% if (session.getAttribute("error") != null) { %>
            <p class="error-message"><%= session.getAttribute("error") %></p>
        <% } %>
        <%
            session.removeAttribute("catIdError");
            session.removeAttribute("catNameError");
            session.removeAttribute("error");
        %>
            <input type="button" value="Back" onclick="history.back()" style="background-color: red;">
            <input type="submit" value="Add Category" name="submit">
        </form>
    </body>
</html>
