/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import jakarta.annotation.Resource;
import jakarta.persistence.*;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.*;
import jakarta.transaction.UserTransaction;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import Model.Category;
import Model.Product;
import Model.ProductService;
import static Servlet.addEmployee.toByteArray;

@MultipartConfig
public class EditProduct extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            String prodId = request.getParameter("prodId");
            ProductService productService = new ProductService(em);
            Product product = productService.getProductById(prodId);
            String prodName = request.getParameter("prodName");
            String prodDesc = request.getParameter("prodDesc");
            String prodPriceStr = request.getParameter("prodPrice");
            double prodPrice = 0.0;
            if (prodPriceStr != null && !prodPriceStr.isEmpty()) {
                try {
                    prodPrice = Double.parseDouble(prodPriceStr);
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }

            int prodQty = Integer.parseInt(request.getParameter("prodQty"));
            String catIdStr = request.getParameter("catId");
            Category catId = new Category(catIdStr);
            Part filePart = request.getPart("prodPic");

            byte[] picBytes = null;
            if (filePart != null && filePart.getSize() > 0) {
                try (InputStream picStream = filePart.getInputStream()) {
                    picBytes = toByteArray(picStream);
                }
            }else{
                picBytes = product.getProdPic();
                System.out.println("prodPic==" + picBytes);
            }
            String prodStatus = "AVAILABLE";

            //form validation
            if (prodName == null || prodName.isEmpty()) {
                session.setAttribute("prodNameError", "Product Name is required.");
            }
            if (prodDesc == null || prodDesc.isEmpty()) {
                session.setAttribute("prodDescError", "Product Description is required.");
            }
            if (prodPrice <= 0) {
                session.setAttribute("prodPriceError", "Product Price must be greater than zero.");
            }

            if (prodQty <= 0) {
                session.setAttribute("prodQtyError", "Product Quantity must be greater than zero.");
            }
            if (catId == null) {
                session.setAttribute("catIdError", "Category ID is required.");
            }

            //add product into db
            if (session.getAttribute("prodIdError") != null || session.getAttribute("prodNameError") != null
                    || session.getAttribute("prodDescError") != null || session.getAttribute("prodPriceError") != null
                    || session.getAttribute("prodPicError") != null || session.getAttribute("prodQtyError") != null
                    || session.getAttribute("catIdError") != null) {
                response.sendRedirect("Admin/editProductForm.jsp?prodId=" + prodId);
            } else {
                product = new Product(prodId, prodName, prodDesc, prodPrice, picBytes, prodQty, catId, prodStatus);

                Query query = em.createNamedQuery("Category.findAll");
                List<Category> categoryList = query.getResultList();
                utx.begin();
                boolean success = productService.updateProduct(product);
                utx.commit();
                request.setAttribute("product", product);
                request.setAttribute("categoryList", categoryList);
                if (success) {
                    response.sendRedirect("ViewProduct");
                    HttpSession msgSession = request.getSession();
                    msgSession.setAttribute("successMessage", "Product details updated successfully!");
                } else {
                    response.sendRedirect("Admin/404.jsp");
                }
            }
        } catch (Exception ex) {
            Logger.getLogger(AddProduct.class.getName()).log(Level.SEVERE, null, ex);
            request.setAttribute("errorMessage", "An error occurred. Please try again.");
            request.getRequestDispatcher("Admin/404.jsp").forward(request, response);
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
