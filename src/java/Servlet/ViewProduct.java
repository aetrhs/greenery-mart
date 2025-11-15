/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import java.io.*;
import java.util.List;
import jakarta.persistence.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.util.ArrayList;
import Model.Category;
import Model.CategoryService;
import Model.Product;
import Model.ProductService;

public class ViewProduct extends HttpServlet {

    @PersistenceContext
    EntityManager em;

   protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            ProductService productService = new ProductService(em);
            List<Product> productList = productService.getAllProducts();
            HttpSession session = request.getSession();
            for (Product product : productList) {
                CategoryService categoryService = new CategoryService(em);
                Category category = categoryService.getCategoryById(product.getCatId().getCatId());
                if (category != null) {
                    String categoryName = category.getCatName();
                    session.setAttribute("catName" + product.getProdId(), categoryName);
                }
            }
            
            CategoryService categoryService = new CategoryService(em);
            List<Category> categoryList = categoryService.getAllCategory();
            session.setAttribute("categoryList", categoryList);
            session.setAttribute("productList", productList);
            response.sendRedirect("Admin/product.jsp");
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
            ProductService productService = new ProductService(em);
            String searchProdId = request.getParameter("searchProdId");

            List<Product> productList;

            if (searchProdId != null && !searchProdId.isEmpty()) {
                // Search for product by ID
                Product product = productService.getProductById(searchProdId);
                productList = new ArrayList<>();

                if (product != null) {
                    productList.add(product);
                }
            } else {
                // If searchProdId is null or empty, get entire product list
                productList = productService.getAllProducts();
            }

            HttpSession session = request.getSession();
            session.setAttribute("productList", productList);
            response.sendRedirect("Admin/product.jsp");
        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("Admin/404.html");
        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}