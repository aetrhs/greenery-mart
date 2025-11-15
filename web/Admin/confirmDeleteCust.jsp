<%@page import="Model.Customer" %>
<%@page import="Model.CustomerService" %>
<%@page import="java.util.*"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Customer Confirmation</title>
        <style>
            .participant-info {
                border-collapse: collapse;
                width: 100%;
                max-width: 500px;
                margin: 20px ;
            }

            .participant-info td {
                border: 1px solid #ddd;
                padding: 10px;
            }

            .participant-info td:first-child {
                font-weight: bold;
                background-color: #f2f2f2;
            }

            .btn {
                display: inline-block;
                margin: 10px;
                padding: 10px 20px;
                border-radius: 5px;
                font-size: 16px;
                font-weight: bold;
                text-decoration: none;
                text-transform: uppercase;
                transition: background-color 0.3s ease-in-out;
            }

            .btn-primary {
                background-color: #007bff;
                color: #fff;
            }

            .btn-primary:hover {
                background-color: #0062cc;
            }

            .btn-danger {
                background-color: #dc3545;
                color: #fff;
            }

            .btn-danger:hover {
                background-color: #c82333;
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
        <h2>Are you sure you want to delete the following Customer?</h2>
        <table class="participant-info">
            <tr>
                <td>Customer Email:</td>
                <td><%= customer.getCustEmail() %></td>
            </tr>
            <tr>
                <td>Customer Name:</td>
                <td><%= customer.getCustName() %></td>
            </tr>
            <tr>
                <td>Customer Phone Number:</td>
                <td><%= customer.getCustPhone() %></td>
            </tr>
            <tr>
                <td>Customer Address:</td>
                <td><%= customer.getCustAddress() %></td>
            </tr>

        </table>
        <a class='btn btn-danger' href="../deleteCustomer?custEmail=<%= customer.getCustEmail() %>">Yes</a>
        <a class='btn btn-primary' href="../displayCustomerList">No</a>
        <%} else {%>
        Customer with Email <%= custEmail %> not found
        <%}%>
    </body>
</html>
