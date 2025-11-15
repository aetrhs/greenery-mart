<%@page import="Model.Category" %>
<%@page import="Model.CategoryService" %>
<%@page import="java.util.*"%>

<html>
    <head>
        <title>Edit Category</title>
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
        <%
        List<Category> categoryList = (List<Category>) session.getAttribute("categoryList");
        if (categoryList == null) {
            out.println("Error: Category list is not available.");
            return;
        }
        String catId = request.getParameter("catId");
        Category category = null;
        for (Category cat : categoryList) {
            if (cat.getCatId().equals(catId)) {
                category = cat;
                break;
            }
        }
        if (category != null) {
        %>
        <h1>Edit Category Details</h1>
        <form action="${pageContext.request.contextPath}/EditCategory" method="POST" >
            <table>
                <tr>
                    <td><label for="name">Category ID:</label></td>
                    <td><input type="text" name="catId" id="catId" value="<%=category.getCatId()%>" readonly></td>
                </tr>
                <tr>
                    <td><label for="name">Category Name:</label></td>
                    <td>
                        <input type="text" name="catName" id="catName" value="<%= category.getCatName() %>" >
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
                session.removeAttribute("catNameError");
                session.removeAttribute("error");
            %>
            <input type="button" value="Back" onclick="history.back()" style="background-color: red;">
            <input type="submit" value="Submit Changes" name="submit">
            <%} else {%>
            <%}%>
        </form>
    </body>
</html>
