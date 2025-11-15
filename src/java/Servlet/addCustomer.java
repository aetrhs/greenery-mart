/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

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
import java.util.logging.Level;
import java.util.logging.Logger;

public class addCustomer extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            CustomerService cs = new CustomerService(em);
            String custEmail = request.getParameter("custEmail");
            String custName = request.getParameter("custName");
            String custPw = request.getParameter("custPw");
            String conCustPw = request.getParameter("conCustPw"); // New parameter for confirm password
            String custPhone = request.getParameter("custPhone");
            String custAddress = request.getParameter("custAddress");
            HttpSession session = request.getSession();

            //////////////////////////////////Validation///////////////////////////////
            StringBuilder errorMessage = new StringBuilder();
            if (custEmail == null || custEmail.isEmpty()) {
                session.setAttribute("emailError", "Email is required");
            } else if (!custEmail.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
                session.setAttribute("emailError", "Invalid email format");
            } else if(cs.checkCustomerEmailExistence(custEmail)){
                session.setAttribute("emailError", "Email Already Exist!");
            }
            
            if (custName == null || custName.isEmpty()) {
                session.setAttribute("nameError", "Name is required");
            }else if(!custName.matches("^[a-zA-Z ]+$")){
                session.setAttribute("nameError", "Invalid name format");
            }
            

            if (custPw == null || custPw.isEmpty()) {
                session.setAttribute("pwError", "Password is required");
            } else if (custPw.length() < 8) {
                session.setAttribute("pwError", "Password must contain at least 8 characters");
            } else if (!custPw.matches("^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]+$")) {
                session.setAttribute("pwError", "Password must contain at least one uppercase letter, one lowercase letter, one number, and one symbol");
            }

            // Confirm password validation
            if (!custPw.equals(conCustPw)) {
                session.setAttribute("conPwError", "Passwords do not match");
            }

            if (custPhone == null || custPhone.isEmpty()) {
                session.setAttribute("phoneError", "Phone number is required");
            } else if (!custPhone.matches("^\\d{3}-\\d{3}-\\d{4}$")) {
                session.setAttribute("phoneError", "Invalid phone number format");
            }
            if (custAddress == null || custAddress.isEmpty()) {
                session.setAttribute("addressError", "Address is required");
            }

            if (session.getAttribute("nameError") != null || session.getAttribute("emailError") != null
                    || session.getAttribute("phoneError") != null || session.getAttribute("addressError") != null
                    || session.getAttribute("pwError") != null || session.getAttribute("conPwError") != null) {
                response.sendRedirect("Admin/addCustForm.jsp");

            } else {

                CustomerService customerservice = new CustomerService(em);
                Customer newCustomer = new Customer(custEmail, custName, custPw, custPhone, custAddress, "Active");
                utx.begin();
                boolean success = customerservice.createCustomer(newCustomer);
                utx.commit();

                HttpSession msgSession = request.getSession();

                msgSession.setAttribute("successMessage", "Customer Added Successfully!");
                response.sendRedirect("displayCustomerList");
            }
        } catch (Exception ex) {
            Logger.getLogger(addCustomer.class.getName()).log(Level.SEVERE, null, ex);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Failed to add customer: " + ex.getMessage());

        }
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