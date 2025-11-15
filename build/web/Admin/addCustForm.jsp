<html>
    <head>
        <title>Add New Customer</title>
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

        <h1>Add Customer Form</h1>
        <form id="customerForm" method="post" action="../addCustomer" ">
            <table>
                <tr>
                    <td><label for="email">Email:</label></td>
                    <td><input type="text" name="custEmail" id="custEmail"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String custEmailError = (String) session.getAttribute("emailError");
           if (custEmailError != null) { %>
           <span class="error-message" style="color: red;"><%= custEmailError %></span>
                        <% } %>
                    </td>
                </tr>

                <tr>
                    <td><label for="name">Name:</label></td>
                    <td><input type="text" name="custName" id="custName"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String custNameError = (String) session.getAttribute("nameError");
           if (custNameError != null) { %>
                        <span class="error-message" style="color: red;"><%= custNameError %></span>
                        <% } %>
                    </td>
                </tr>



                <tr>
                    <td><label for="student_id">Password:</label></td>
                    <td><input type="password" name="custPw" id="custPw"></td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <% String custPwError = (String) session.getAttribute("pwError");
           if (custPwError != null) { %>
                        <span class="error-message" style="color: red;"><%= custPwError %></span>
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
                    <td><label for="programme">Phone Number</label></td>
                    <td><input type="text" name="custPhone" id="custPhone" placeholder="01X-XXX-XXXX"></td>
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
                    <td><input type="text" name="custAddress" id="custAddress"></td>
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
            <input type="submit" value="Add Customer" name="submit">

        </form>

        <script>
            setTimeout(function () {
                var errorMessages = document.getElementsByClassName('error-message');
                for (var i = 0; i < errorMessages.length; i++) {
                    errorMessages[i].style.display = 'none';
                }
            <%
            session.removeAttribute("nameError");
            session.removeAttribute("emailError");
            session.removeAttribute("pwError");
            session.removeAttribute("conPwError");
            session.removeAttribute("phoneError");
            session.removeAttribute("addressError");
            %>

            }, 5000);
        </script>


    </body>
</html>
