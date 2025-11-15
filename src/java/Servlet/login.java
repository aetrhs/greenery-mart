/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import java.io.IOException;
import java.util.List;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import Model.Employee;
import Model.Customer;
import jakarta.servlet.http.HttpSession;

public class login extends HttpServlet {

    @PersistenceContext
    EntityManager em;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String username = request.getParameter("signin-username");
            String password = request.getParameter("signin-password");
            HttpSession session = request.getSession();

            if (isValidCustomer(username, password)) {
                Customer customer = em.find(Customer.class, username);

                session.setAttribute("customerLogin", customer);
                response.sendRedirect("homePage");

            } else if (isValidAdmin(username, password)) {
                Employee employee = em.find(Employee.class, username);
                
                String managerID = "E001";                
                
                if(employee.getEmpId().equals(managerID)){
                    session.setAttribute("role", "manager");
                }else{
                    session.setAttribute("role", "staff");
                }

                session.setAttribute("employeeLogin", employee);
                response.sendRedirect("dashboard");
            } else {
                session.setAttribute("errorMsg", "Invalid username or password!");
                response.sendRedirect("login.jsp");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }

    }

    private boolean isValidCustomer(String username, String password) {
        List<Customer> customer = em.createNamedQuery("Customer.findByCustEmailAndCustPw", Customer.class)
                .setParameter("custEmail", username)
                .setParameter("custPw", password)
                .setParameter("status", "Active")
                .getResultList();

        return !customer.isEmpty();
    }

    private boolean isValidAdmin(String username, String password) {
        List<Employee> employees = em.createNamedQuery("Employee.findByEmpIdAndEmpPw", Employee.class)
                .setParameter("empId", username)
                .setParameter("empPw", password)
                .getResultList();

        return !employees.isEmpty();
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
