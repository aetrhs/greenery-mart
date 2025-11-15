/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import jakarta.persistence.*;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.util.ArrayList;
import java.util.List;
import Model.Category;
import Model.CategoryService;

public class ViewCategory extends HttpServlet {

    @PersistenceContext
    EntityManager em;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            CategoryService categoryService = new CategoryService(em);

            HttpSession session = request.getSession();
            String status = request.getParameter("status");
            String searchQuery = request.getParameter("search-category");

            if (status != null) {
                session.setAttribute("selectedStatus", status);
            }
            List<Category> categoryList;
            if (searchQuery != null && !searchQuery.isEmpty()) {
                Category category = categoryService.getCategoryById(searchQuery);
                categoryList = new ArrayList<>();
                if (category != null) {
                    categoryList.add(category);
                }

            } else if (status != null && !status.equals("All")) {
                categoryList = categoryService.getCategoryByStatus(status);
            } else {
                categoryList = categoryService.getAllCategory();
            }

            session.setAttribute("categoryList", categoryList);
            response.sendRedirect("Admin/category.jsp");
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
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
