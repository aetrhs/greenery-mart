/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.Category;
import Model.CategoryService;
import Model.DashboardService;
import Model.Product;
import Model.ProductService;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;

public class homePage extends HttpServlet {

    @PersistenceContext
    EntityManager em;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            ProductService productService = new ProductService(em);
            List<Product> productList = productService.getAllProducts();
            HttpSession session = request.getSession();
            CategoryService categoryService = new CategoryService(em);
            List<Category> categoryList = categoryService.getAllCategory();
            session.setAttribute("categoryList", categoryList);
            session.setAttribute("productList", productList);
            List<Product> top9Products = productService.getTop9Products();
            session.setAttribute("top9Products", top9Products);

            DashboardService ds = new DashboardService(em);
            long customerCount = ds.getCustomerCount();
            long productCount = ds.getProductCount();
            session.setAttribute("customerCount", customerCount);
            session.setAttribute("productCount", productCount);

            response.sendRedirect("Customer/index.jsp");

        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("Customer/404.jsp");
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
