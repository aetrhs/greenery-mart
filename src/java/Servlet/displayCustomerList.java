/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.Customer;
import Model.CustomerService;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;

public class displayCustomerList extends HttpServlet {

    @PersistenceContext
    EntityManager em;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            CustomerService es = new CustomerService(em);
            List<Customer> custList = es.getAllCustomers();
            HttpSession session = request.getSession();
            session.setAttribute("custList", custList);
            response.sendRedirect("Admin/customer.jsp");
        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("Admin/404.html");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            CustomerService customerservice = new CustomerService(em);
            String searchCustEmail = request.getParameter("searchCustEmail");

            List<Customer> custList;

            if (searchCustEmail != null && !searchCustEmail.isEmpty()) {
                Customer customer = customerservice.getCustomerByEmail(searchCustEmail);
                custList = new ArrayList<>();

                if (customer != null) {
                    custList.add(customer);
                }
            } else {
                custList = customerservice.getAllCustomers();
            }

            HttpSession session = request.getSession();
            session.setAttribute("custList", custList);
            response.sendRedirect("Admin/customer.jsp");
        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("Admin/404.html");
        }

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
