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

/**
 *
 * @author 60108
 */
public class editCustomer extends HttpServlet {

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
            String custPhone = request.getParameter("custPhone");
            String custAddress = request.getParameter("custAddress");
            HttpSession session = request.getSession();

            StringBuilder errorMessage = new StringBuilder();
                        
           
            if (custPhone == null || custPhone.isEmpty()) {
                session.setAttribute("phoneError", "Phone number is required");
            } else if (!custPhone.matches("01[0-9]-[0-9]{3}-[0-9]{4}"))  {
                session.setAttribute("phoneError", "Invalid phone number format");
            }
            if (custAddress == null || custAddress.isEmpty()) {
                session.setAttribute("addressError", "Address is required");
            }

            if (session.getAttribute("nameError") != null
                    || session.getAttribute("phoneError") != null || session.getAttribute("addressError") != null) {
                response.sendRedirect("Admin/editCustForm.jsp?custEmail=" + custEmail);
            } else {

                Customer updateCustomer = new Customer(custEmail, custName ,custPw, custPhone, custAddress, "Active");
                CustomerService customerservice = new CustomerService(em);

                utx.begin();
                boolean success = customerservice.updateCustomer(updateCustomer);
                utx.commit();

                HttpSession msgSession = request.getSession();
                msgSession.setAttribute("successMessage", "Customer Edited Successfully!");
                response.sendRedirect("displayCustomerList");
            }
        } catch (Exception ex) {
            Logger.getLogger(addCustomer.class.getName()).log(Level.SEVERE, null, ex);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Failed to update customer: " + ex.getMessage());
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
