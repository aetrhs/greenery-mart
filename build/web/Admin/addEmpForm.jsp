<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Add Employee</title>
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

            .error {
                color: red;
                display: block;
                margin-top: 5px;
            }
        </style>
    </head>
    <body>
        <h1>Add Employee Form</h1>
        <form method="post" action="../addEmployee" enctype="multipart/form-data">
            <table>
                <tr>
                    <td><label for="name">Employee ID:</label></td>
                    <td><input type="text" name="empId" id="empId"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String empIdError = (String) session.getAttribute("idError");
           if (empIdError != null) { %>
                        <span class="error-message" style="color: red;"><%= empIdError %></span>
                        <% } %>
                    </td>
                </tr>
                <tr>
                    <td><label for="name">Employee Name:</label></td>
                    <td><input type="text" name="empName" id="empName"></td>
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
                    <td><input type="email" name="empEmail" id="empEmail"></td>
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
                    <td><label for="student_id">Employee Password:</label></td>
                    <td><input type="password" name="empPw" id="empPw"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String empPwError = (String) session.getAttribute("pwError");
           if (empPwError != null) { %>
                        <span class="error-message" style="color: red;"><%= empPwError %></span>
                        <% } %>
                    </td>
                </tr>
                <tr>
                    <td><label for="student_id">Confirm Password:</label></td>
                    <td><input type="password" name="conCustPw" id="conCustPw"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String conPwError = (String) session.getAttribute("conPwError");
           if (conPwError != null) { %>
                        <span class="error-message" style="color: red;"><%= conPwError %></span>
                        <% } %>
                    </td>
                </tr>
                <tr>
                    <td><label for="programme">Employee Phone Number: </label></td>
                    <td><input type="text" name="empPhone" id="empPhone"></td>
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

                <tr>
                    <td><label for="gender">Employee Designation:</label></td>
                    <td><input type="text" name="empRole" id="empRole"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String empRoleError = (String) session.getAttribute("roleError");
           if (empRoleError != null) { %>
                        <span class="error-message" style="color: red;"><%= empRoleError %></span>
                        <% } %>
                    </td>
                </tr>

                <tr>
                    <td><label for="gender">Employee Profile Picture:</label></td>
                    <td><input type="file" name="empPic" id="empPic"></td>
                </tr>

            </table>

            <input type="button" value="Back" onclick="window.location.href = '../displayEmployeeList'" style="background-color: red;">
            <input type="submit" value="Add Employee" name="submit">

        </form>

        <script>
            setTimeout(function () {
                var errorMessages = document.getElementsByClassName('error-message');
                for (var i = 0; i < errorMessages.length; i++) {
                    errorMessages[i].style.display = 'none';
                }
            <%
            session.removeAttribute("idError");
            session.removeAttribute("nameError");
            session.removeAttribute("emailError");
            session.removeAttribute("pwError");
            session.removeAttribute("conPwError");
            session.removeAttribute("phoneError");
            session.removeAttribute("addressError");
            session.removeAttribute("roleError");
            %>

            }, 5000);
        </script>
    </body>
</html>
