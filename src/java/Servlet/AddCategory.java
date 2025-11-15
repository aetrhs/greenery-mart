/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.Category;
import Model.CategoryService;
import java.io.*;
import java.util.logging.*;
import jakarta.annotation.Resource;
import jakarta.persistence.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.transaction.UserTransaction;
import java.util.List;
import java.util.regex.*;

public class AddCategory extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String catId = request.getParameter("catId");
            String catName = request.getParameter("catName");
            String catStatus = "AVAILABLE";
            HttpSession session = request.getSession();

            if (catId == null || catId.isEmpty()) {
                session.setAttribute("catIdError", "Category ID is required.");
            } else if (!validCatId(catId)) {
                session.setAttribute("catIdError", "Invalid ID format. Category ID example: C000");
            } else if (catIdExists(catId)) {
                session.setAttribute("catIdError", "Category ID already exists.");
            }

            if (catName == null || catName.isEmpty()) {
                session.setAttribute("catNameError", "Category Name is required.");
            }

            if (session.getAttribute("catIdError") != null || session.getAttribute("catNameError") != null) {
                request.getRequestDispatcher("Admin/addCategoryForm.jsp").forward(request, response);
            } else {
                Category category = new Category(catId, catName, catStatus);
                CategoryService categoryService = new CategoryService(em);
                utx.begin();
                boolean success = categoryService.addCategory(category);
                utx.commit();
                if (success) {
                    HttpSession msgSession = request.getSession();
                    msgSession.setAttribute("successMessage", "New category added successfully!");
                    response.sendRedirect("ViewCategory");
                } else {
                    session.setAttribute("error", "Error adding category. Please try again.");
                    request.getRequestDispatcher("Admin/addCategoryForm.jsp").forward(request, response);
                }
            }
        } catch (Exception ex) {
            Logger.getLogger(AddCategory.class.getName()).log(Level.SEVERE, null, ex);
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    private boolean validCatId(String catId) {
        Pattern pattern = Pattern.compile("C\\d{3}");
        Matcher matcher = pattern.matcher(catId);
        return matcher.matches();
    }

    private boolean catIdExists(String catId) {
        try {
            CategoryService categoryService = new CategoryService(em);
            Category category = categoryService.getCategoryById(catId);
            return category != null;
        } catch (Exception e) {
            return false;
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
