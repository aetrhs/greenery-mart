/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.Employee;
import Model.EmployeeService;
import jakarta.annotation.Resource;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import jakarta.transaction.UserTransaction;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;

@MultipartConfig
public class addEmployee extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String id = request.getParameter("empId");
            String name = request.getParameter("empName");
            String email = request.getParameter("empEmail");
            String password = request.getParameter("empPw");
            String conCustPw = request.getParameter("conCustPw");
            String phone = request.getParameter("empPhone");
            String role = request.getParameter("empRole");
            Part filePart = request.getPart("empPic");
            
            EmployeeService es = new EmployeeService(em);

            byte[] picBytes = null;
            if (filePart != null && filePart.getSize() > 0) {
                try (InputStream picStream = filePart.getInputStream()) {
                    picBytes = toByteArray(picStream);
                }
            }

            HttpSession session = request.getSession();
            
            
            Employee empList = em.find(Employee.class, id);
            if (id == null || id.isEmpty()) {
                session.setAttribute("idError", "ID is required");
            }else if(!id.matches("E\\d{3}")){
                session.setAttribute("idError", "Invalid ID format. Employee ID Example: E001");
            }
            
            if (empList != null) {
                session.setAttribute("idError", "Employee Already Exist");
            }
                                    
            if (name == null || name.isEmpty()) {
                session.setAttribute("nameError", "Name is required");
            }else if (!name.matches("^[a-zA-Z ]+$")) {
                session.setAttribute("nameError", "Invalid name format");
            }
            
            if (email == null || email.isEmpty()) {
                session.setAttribute("emailError", "Email is required");
            } else if (!email.matches("^[a-zA-Z0-9+_.-]+@[a-zA-Z0-9.-]+$")) {
                session.setAttribute("emailError", "Invalid email format");
            }

            if (password == null || password.isEmpty()) {
                session.setAttribute("pwError", "Password is required");
            } else if (password.length() < 8) {
                session.setAttribute("pwError", "Password must contain at least 8 characters");
            } else if (!password.matches("^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@$!%*?&])[A-Za-z\\d@$!%*?&]+$")) {
                session.setAttribute("pwError", "Password must contain at least one uppercase letter, one lowercase letter, one number, and one symbol");
            }
            
            if (!password.equals(conCustPw)) {
                session.setAttribute("conPwError", "Passwords do not match");
            }

            if (phone == null || phone.isEmpty()) {
                session.setAttribute("phoneError", "Phone number is required");
            } else if (!phone.matches("01[0-9]-[0-9]{3}-[0-9]{4}")) {
                session.setAttribute("phoneError", "Invalid phone number format");
            }
            
            if (role == null || role.isEmpty()) {
                session.setAttribute("roleError", "Please fill in the role");
            }

            if (session.getAttribute("idError") != null || session.getAttribute("nameError") != null || session.getAttribute("emailError") != null
                    || session.getAttribute("phoneError") != null || session.getAttribute("addressError") != null
                    || session.getAttribute("pwError") != null || session.getAttribute("conPwError") != null || session.getAttribute("roleError") != null) {
                response.sendRedirect("Admin/addEmpForm.jsp");
            } else {                
                Employee employee = new Employee(id, name, email, password, phone, role, picBytes);

                utx.begin();
                es.createEmployee(employee);
                utx.commit();
                HttpSession msgSession = request.getSession();
                msgSession.setAttribute("successMessage", "Employee Added Successfully!");
                response.sendRedirect("displayEmployeeList");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("Admin/404.html");
        }
    }

    public static byte[] toByteArray(InputStream inputStream) throws IOException {
        ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
        byte[] buffer = new byte[1024];
        int length;
        while ((length = inputStream.read(buffer)) != -1) {
            outputStream.write(buffer, 0, length);
        }
        return outputStream.toByteArray();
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