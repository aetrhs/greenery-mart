<%@page import="Model.Customer" %>
<%@page import="Model.CustomerService" %>
<%@page import="java.util.*"%>

<html>
    <head>
        <title>Edit Customer</title>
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
            List<Customer> custList = (List<Customer>) session.getAttribute("custList");
    if (custList == null) {
        out.println("Error: Customer list is not available.");
        return;
        }
        String custEmail = request.getParameter("custEmail");
        Customer customer = null;
        for (Customer cust : custList) {
            if (cust.getCustEmail().equals(custEmail)) {
                customer = cust;
                break;
            }
        }
        if (customer != null) {
        %>
        <h1>Edit Customer Form</h1>
        <form method="post" action="../editCustomer">
            <table>
                <tr>
                    <td><input type="hidden" name="custEmail" id="custEmail" value="<%= customer.getCustEmail() %>"></td>
                </tr>
                <tr>
                    <td><label for="name">Name:</label></td>
                    <td><input type="text" name="custName" id="custName" value="<%= customer.getCustName() %>" readonly></td>
                </tr>
                
                <tr>
                    <td><input type="hidden" name="custPw" id="custPw" value="<%= customer.getCustPw() %>"></td>
                </tr>


                <tr>
                    <td><label for="programme">Phone Number</label></td>
                    <td><input type="text" name="custPhone" id="custPhone" value="<%= customer.getCustPhone() %>"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String custPhoneError = (String) session.getAttribute("phoneError");
           if (custPhoneError != null) { %>
                        <span class="error-message" style="color: red;"><%= custPhoneError %></span>
                        <% } %>
                    </td>
                </tr>


                <tr>
                    <td><label for="gender">Address:</label></td>
                    <td><input type="text" name="custAddress" id="custAddress" value="<%= customer.getCustAddress() %>"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String custAddressError = (String) session.getAttribute("addressError");
           if (custAddressError != null) { %>
                        <span class="error-message" style="color: red;"><%= custAddressError %></span>
                        <% } %>
                    </td>
                </tr>

            </table>

            <input type="button" value="Back" onclick="window.location.href = '../displayCustomerList'" style="background-color: red;">
            <input type="submit" value="Confirm Edit" name="submit">
            <%} else {%>
            Customer with email <%= custEmail %> not found
            <%}%>
        </form>

        <script>
            setTimeout(function () {
                var errorMessages = document.getElementsByClassName('error-message');
                for (var i = 0; i < errorMessages.length; i++) {
                    errorMessages[i].style.display = 'none';
                }
            <%
    session.removeAttribute("phoneError");
    session.removeAttribute("addressError");
            %>

            }, 5000);
        </script>
    </body>
</html>
