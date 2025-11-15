/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.Employee;
import Model.EmployeeService;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;

public class displayEmployeeList extends HttpServlet {

    @PersistenceContext
    EntityManager em;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            EmployeeService es = new EmployeeService(em);
            List<Employee> empList = es.getAllEmployees();
            HttpSession session = request.getSession();
            session.setAttribute("empList", empList);
            response.sendRedirect("Admin/employee.jsp");

        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("Admin/404.jsp");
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
        try {
            EmployeeService employeeService = new EmployeeService(em);
            String searchEmpId = request.getParameter("searchEmpId");

            List<Employee> empList;

            if (searchEmpId != null && !searchEmpId.isEmpty()) {
                Employee employee = employeeService.getEmployeeById(searchEmpId);
                empList = new ArrayList<>();

                if (employee != null) {
                    empList.add(employee);
                }
            } else {
                empList = employeeService.getAllEmployees();
            }

            HttpSession session = request.getSession();
            session.setAttribute("empList", empList);
            response.sendRedirect("Admin/employee.jsp");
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
