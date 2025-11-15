<%@page import="Model.Employee" %>
<%@page import="Model.EmployeeService" %>
<%@page import="java.util.*"%>

<html>
    <head>
        <title>Edit Employee Details</title>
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
            List<Employee> empList = (List<Employee>) session.getAttribute("empList");
    if (empList == null) {
        out.println("Error: Employee list is not available.");
        return;
        }
        String empId = request.getParameter("empId");
        Employee employee = null;
        for (Employee emp : empList) {
            if (emp.getEmpId().equals(empId)) {
                employee = emp;
                break;
            }
        }
        if (employee != null) {
        %>
        <h1>Edit Employee Form</h1>
        <form method="post" action="../editEmployee" enctype="multipart/form-data">
            <table>
                <tr>
                    <td><input type="hidden" name="empId" id="empId" value="<%=employee.getEmpId()%>"></td>
                </tr>
                <tr>
                    <td><label for="name">Employee Name:</label></td>
                    <td><input type="text" name="empName" id="empName" value="<%= employee.getEmpName() %>"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String empNameError = (String) session.getAttribute("nameError");
           if (empNameError != null) { %>
                        <span class="error-message" style="color: red;"><%= empNameError %></span>
                        <% } %>
                    </td>
                </tr>

                <tr>
                    <td><label for="email">Employee Email:</label></td>
                    <td><input type="email" name="empEmail" id="empEmail" value="<%= employee.getEmpEmail() %>"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String empEmailError = (String) session.getAttribute("emailError");
           if (empEmailError != null) { %>
                        <span class="error-message" style="color: red;"><%= empEmailError %></span>
                        <% } %>
                    </td>
                </tr>

                <tr>
                <input type="hidden" name="empPw" id="empPw" value="<%= employee.getEmpPw() %>">
                </tr>


                <tr>
                    <td><label for="programme">Employee Phone Number: </label></td>
                    <td><input type="text" name="empPhone" id="empPhone" value="<%= employee.getEmpPhone() %>"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String empPhoneError = (String) session.getAttribute("phoneError");
           if (empPhoneError != null) { %>
                        <span class="error-message" style="color: red;"><%= empPhoneError %></span>
                        <% } %>
                    </td>
                </tr>
                <% if (employee.getEmpId().equals("E001")) { %>
                <tr>
                    <td><label for="gender">Employee Designation:</label></td>
                    <td><input type="text" name="empRole" id="empRole" value="<%= employee.getEmpRole() %>" readonly></td>
                </tr>
                <% } else { %>
                <tr>
                    <td><label for="gender">Employee Designation:</label></td>
                    <td><input type="text" name="empRole" id="empRole" value="<%= employee.getEmpRole() %>"></td>
                </tr>
                <% } %>
                <tr>
                    <td><label for="gender">Employee Profile Picture:</label></td>
                    <td>
                        <% if (employee.getEmpPic() == null) { %>
                        <img class="profile-image" src="assets/images/default-profile-photo.jpg" alt="Default Profile Image" style="width: 36px; height: 36px; border-radius: 100%; "><br>
                        <% } else { %>
                        <img id="preview" src="data:image/png;base64, <%= employee.getEmpPicBase64() %>" style="width: 36px; height: 36px; border-radius: 100%; "><br>
                        <% } %>


                        <input type="file" name="empPic" id="empPic" onchange="previewImage(event)">
                    </td>
                </tr>

            </table>

            <input type="button" value="Back" onclick="window.location.href = '../displayEmployeeList'" style="background-color: red;">
            <input type="submit" value="Confirm Edit" name="submit">
            <%} else {%>
            Customer with ID <%=employee.getEmpId()%> not found
            <%}%>
        </form>


        <script>
            // Function to preview the selected image
            function previewImage(event) {
                var input = event.target;
                var reader = new FileReader();
                reader.onload = function () {
                    var dataURL = reader.result;
                    var img = document.getElementById('preview');
                    img.src = dataURL;
                };
                reader.readAsDataURL(input.files[0]);
            }

            setTimeout(function () {
                var errorMessages = document.getElementsByClassName('error-message');
                for (var i = 0; i < errorMessages.length; i++) {
                    errorMessages[i].style.display = 'none';
                }
            <%
            session.removeAttribute("nameError");
            session.removeAttribute("emailError");
            session.removeAttribute("phoneError");
            session.removeAttribute("addressError");
            %>

            }, 5000);
        </script>
    </body>
</html>
