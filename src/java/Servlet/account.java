/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.Employee;
import Model.EmployeeService;
import Model.Customer;
import Model.CustomerService;
import static Servlet.addEmployee.toByteArray;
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
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.Part;
import java.io.InputStream;

@MultipartConfig

public class account extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String empId = request.getParameter("empId");
            Part filePart = request.getPart("profile-pic");
            String newEmail = request.getParameter("email");
            String newPhoneNo = request.getParameter("phone");
            String newPassword = request.getParameter("password");
            String confirmPassword = request.getParameter("confirmPassword");

            String custEmail = request.getParameter("custEmail");
            String custNewPhone = request.getParameter("cust-phone");
            String custNewAddress = request.getParameter("cust-address");
            String custNewPassword = request.getParameter("cust-password");
            String custConfirmPassword = request.getParameter("cust-confirmPassword");

            EmployeeService es = new EmployeeService(em);
            CustomerService cs = new CustomerService(em);

            if (empId != null) {
                Employee employee = em.find(Employee.class, empId);
                String existingEmail = employee.getEmpEmail();
                String existingPhoneNo = employee.getEmpPhone();

                if (employee != null) {
                    if (filePart != null && filePart.getSize() > 0) {
                        try (InputStream picStream = filePart.getInputStream()) {
                            byte[] picBytes = toByteArray(picStream);
                            utx.begin();
                            employee.setEmpPic(picBytes);
                            es.updateEmployeeDetails(employee);
                            utx.commit();
                            HttpSession msgSession = request.getSession();
                            msgSession.setAttribute("successMessage", "Profile picture updated successfully!");
                        } catch (Exception ex) {
                            ex.printStackTrace();
                            response.sendRedirect("Admin/404.html");
                        }
                    }

                    if (newEmail != null && !newEmail.isEmpty() && !newEmail.equals(existingEmail)) {
                        utx.begin();
                        employee.setEmpEmail(newEmail);
                        es.updateEmployeeDetails(employee);
                        utx.commit();
                        HttpSession msgSession = request.getSession();
                        msgSession.setAttribute("successMessage", "Email updated successfully!");
                    }

                    if (newPhoneNo != null && !newPhoneNo.isEmpty() && !newPhoneNo.equals(existingPhoneNo)) {
                        utx.begin();
                        employee.setEmpPhone(newPhoneNo);
                        es.updateEmployeeDetails(employee);
                        utx.commit();
                        HttpSession msgSession = request.getSession();
                        msgSession.setAttribute("successMessage", "Phone number updated successfully!");
                    }

                    if (newPassword != null && !newPassword.isEmpty() && newPassword.equals(confirmPassword)) {
                        utx.begin();
                        employee.setEmpPw(newPassword);
                        es.updateEmployeeDetails(employee);
                        utx.commit();
                        HttpSession msgSession = request.getSession();
                        msgSession.setAttribute("successMessage", "Password updated successfully!");
                    }

                    Employee newEmployeeDetails = em.find(Employee.class, empId);

                    HttpSession session = request.getSession();
                    session.setAttribute("employeeLogin", newEmployeeDetails);
                    response.sendRedirect("Admin/account.jsp");

                }

            } else if (custEmail != null) {
                Customer customer = em.find(Customer.class, custEmail);

                String custExistingPhoneNo = customer.getCustPhone();
                String custExistingAddress = customer.getCustAddress();

                if (customer != null) {
                    if (custNewPhone != null && !custNewPhone.isEmpty() && !custNewPhone.equals(custExistingPhoneNo)) {
                        utx.begin();
                        customer.setCustPhone(custNewPhone);
                        cs.updateCustomerDetails(customer);
                        utx.commit();
                        HttpSession msgSession = request.getSession();
                        msgSession.setAttribute("successMessage", "Phone number updated successfully!");
                    }

                    if (custNewAddress != null && !custNewAddress.isEmpty() && !custNewAddress.equals(custExistingAddress)) {
                        utx.begin();
                        customer.setCustAddress(custNewAddress);
                        cs.updateCustomerDetails(customer);
                        utx.commit();
                        HttpSession msgSession = request.getSession();
                        msgSession.setAttribute("successMessage", "Address updated successfully!");
                    }

                    if (custNewPassword != null && !custNewPassword.isEmpty() && custNewPassword.equals(custConfirmPassword)) {
                        utx.begin();
                        customer.setCustPw(custNewPassword);
                        cs.updateCustomerDetails(customer);
                        utx.commit();
                        HttpSession msgSession = request.getSession();
                        msgSession.setAttribute("successMessage", "Password updated successfully!");
                    }

                    Customer newCustomerDetails = em.find(Customer.class, custEmail);

                    HttpSession session = request.getSession();
                    session.setAttribute("customerLogin", newCustomerDetails);
                    response.sendRedirect("Customer/account.jsp");
                }
            }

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
