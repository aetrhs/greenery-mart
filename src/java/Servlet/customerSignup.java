/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.Cart;
import Model.CartService;
import Model.Customer;
import Model.CustomerService;
import jakarta.annotation.Resource;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.transaction.UserTransaction;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class customerSignup extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    String host = "jdbc:derby://localhost:1527/GreeneryMart";
    String user = "greenerymart";
    String password = "greenerymart";
    Connection conn;
    PreparedStatement stmt;
    ResultSet resultSet;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String name = request.getParameter("signup-name");
            String email = request.getParameter("signup-email");
            String phone = request.getParameter("signup-phone");
            String address = request.getParameter("signup-address");
            String password = request.getParameter("signup-password");
            String confirmPassword = request.getParameter("signup-confirm-password");

            Customer customerList = em.find(Customer.class, email);

            HttpSession session = request.getSession();
            if (name == null || name.isEmpty()) {
                session.setAttribute("nameError", "Name is required");
            } else if (!isValidName(name)) {
                session.setAttribute("nameError", "Invalid name format");
            }

            if (customerList != null) {
                session.setAttribute("emailError", "Email already exists");
            }

            if (email == null || email.isEmpty()) {
                session.setAttribute("emailError", "Email is required");
            } else if (!isValidEmail(email)) {
                session.setAttribute("emailError", "Invalid email format");
            }

            if (phone == null || phone.isEmpty()) {
                session.setAttribute("phoneError", "Phone number is required");
            } else if (!isValidPhone(phone)) {
                session.setAttribute("phoneError", "Invalid phone number format");
            }

            if (address == null || address.isEmpty()) {
                session.setAttribute("addressError", "Address is required");
            }

            if (password == null || password.isEmpty()) {
                session.setAttribute("passwordError", "Password is required");
            } else if (!isValidPassword(password)) {
                session.setAttribute("passwordError", "Password must have at least 8 characters, at least 1 uppercase letter, 1 lowercase letter, 1 symbol, and 1 number");
            }

            if (confirmPassword == null || confirmPassword.isEmpty()) {
                session.setAttribute("confirmPasswordError", "Please confirm password");
            } else if (!confirmPassword.equals(password)) {
                session.setAttribute("confirmPasswordError", "Passwords do not match");
            }

            if (session.getAttribute("nameError") != null || session.getAttribute("emailError") != null
                    || session.getAttribute("phoneError") != null || session.getAttribute("addressError") != null
                    || session.getAttribute("passwordError") != null
                    || session.getAttribute("confirmPasswordError") != null) {
                response.sendRedirect("signup.jsp");
            } else {
                CustomerService cs = new CustomerService(em);
                Customer customer = new Customer(email, name, password, phone, address, "Active");

                utx.begin();
                cs.createCustomer(customer);
                utx.commit();

                Customer newCustomer = em.find(Customer.class, email);
                
                CartService cts = new CartService(em);
                String cartId = cts.generateUniqueCartId();
                Cart customerCart = new Cart(cartId, newCustomer, BigDecimal.ZERO, BigDecimal.ZERO);

                utx.begin();
                cts.createCart(customerCart);
                utx.commit();

                HttpSession msgSession = request.getSession();
                msgSession.setAttribute("successMessage", "You have signed up successfully!");
                response.sendRedirect("login.jsp");
            }

        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    private boolean isValidName(String name) {
        Pattern pattern = Pattern.compile("^[a-zA-Z ]+$");
        Matcher matcher = pattern.matcher(name);
        return matcher.matches();
    }

    private boolean isValidEmail(String email) {
        Pattern pattern = Pattern.compile("^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+$");
        Matcher matcher = pattern.matcher(email);
        return matcher.matches();
    }

    private boolean isValidPhone(String phone) {
        Pattern pattern = Pattern.compile("01[0-9]-[0-9]{3}-[0-9]{4}");
        Matcher matcher = pattern.matcher(phone);
        return matcher.matches();
    }

    private boolean isValidPassword(String password) {
        Pattern pattern = Pattern.compile("^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]{8,}$");
        Matcher matcher = pattern.matcher(password);
        return matcher.matches();
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
