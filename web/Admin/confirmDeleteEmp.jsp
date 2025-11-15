<%@page import="Model.Employee" %>
<%@page import="Model.EmployeeService" %>
<%@page import="java.util.*"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Employee</title>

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
            List<Employee> empList = (List<Employee>) session.getAttribute("empList");
    if (empList == null) {
        // If empList is null, handle the error gracefully
        out.println("Error: Customer list is not available.");
        return;
        }
        String empId = request.getParameter("empId");
        Employee employee = null;
        // Retrieve customer details based on custId
        for (Employee emp : empList) {
            if (emp.getEmpId().equals(empId)) {
                employee = emp;
                break;
            }
        }
        if (employee != null) {
        %>
        <h2>Are you sure you want to delete the following Employee?</h2>
        <table class="participant-info">
            <tr>
                <td>Employee ID:</td>
                <td><%=employee.getEmpId()%></td>
            </tr>
            <tr>
                <td>Employee Name:</td>
                <td><%= employee.getEmpName() %></td>
            </tr>
            <tr>
                <td>Employee Email:</td>
                <td><%= employee.getEmpEmail() %></td>
            </tr>
            <tr>
                <td>Employee Phone Number</td>
                <td><%= employee.getEmpPhone() %></td>
            </tr>
            <tr>
                <td>Employee Designation:</td>
                <td><%= employee.getEmpRole() %></td>
            </tr>
            <tr>
                <td>Profile Picture:</td>
                <td>
                    <% if (employee.getEmpPic() == null) { %>
                    <img class="profile-image" src="assets/images/default-profile-photo.jpg" alt="Default Product Image" style="width: 100px; height: 100px">
                    <% } else { %>
                    <img src="data:image/jpeg;base64, <%= Base64.getEncoder().encodeToString(employee.getEmpPic()) %>" alt="Profile Picture" width="100" height="100"><br>
                    <% } %>
                </td>
            </tr>
        </table>


        <a class='btn btn-danger' href="../deleteEmployee?empId=<%= employee.getEmpId() %>">Yes</a>
        <a class='btn btn-primary' href="../displayEmployeeList">No</a>
        <%} else {%>
        Employee with ID <%= empId %> not found
        <%}%>

    </body>
</html>
