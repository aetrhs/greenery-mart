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
import java.io.InputStream;
import java.util.logging.Level;
import java.util.logging.Logger;
import static Servlet.addEmployee.toByteArray;

@MultipartConfig
public class editEmployee extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            EmployeeService es = new EmployeeService(em);
            String id = request.getParameter("empId");
            String name = request.getParameter("empName");
            String email = request.getParameter("empEmail");
            String password = request.getParameter("empPw");
            String conCustPw = request.getParameter("conCustPw");
            String phone = request.getParameter("empPhone");
            String role = request.getParameter("empRole");
            Part filePart = request.getPart("empPic");
            HttpSession session = request.getSession();

            byte[] picBytes = null;
            if (filePart != null && filePart.getSize() > 0) {
                try (InputStream picStream = filePart.getInputStream()) {
                    picBytes = toByteArray(picStream);
                }
            }

            StringBuilder errorMessage = new StringBuilder();
            
            if (name == null || name.isEmpty()) {
                session.setAttribute("nameError", "Name is required");
            } else if(!name.matches("^[a-zA-Z ]+$")){
                session.setAttribute("nameError", "Invalid Name Format");
            }
            if (email == null || email.isEmpty()) {
                session.setAttribute("emailError", "Email is required");
            } else if (!email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
                session.setAttribute("emailError", "Invalid email format");
            }

            if (phone == null || phone.isEmpty()) {
                session.setAttribute("phoneError", "Phone number is required");
            } else if (!phone.matches("01[0-9]-[0-9]{3}-[0-9]{4}")) {
                session.setAttribute("phoneError", "Invalid phone number format");
            }
            
            if (role == null || role.isEmpty()) {
                session.setAttribute("roleError", "Please fill in the role");
            }
            

            if (session.getAttribute("nameError") != null || session.getAttribute("emailError") != null
                    || session.getAttribute("phoneError") != null || session.getAttribute("roleError") != null) {
                response.sendRedirect("Admin/editEmpForm.jsp?empId=" + id);
            } else {

                Employee employee = new Employee(id, name, email, password, phone, role, picBytes);

                utx.begin();
                boolean success = es.updateEmployee(employee);
                utx.commit();
                HttpSession msgSession = request.getSession();
                msgSession.setAttribute("successMessage", "Employee edited successfully!");
                response.sendRedirect("displayEmployeeList");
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
