/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import jakarta.annotation.Resource;
import jakarta.persistence.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.*;
import jakarta.transaction.UserTransaction;
import java.io.*;
import java.util.*;
import java.util.logging.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import Model.Category;
import Model.Product;
import Model.ProductService;

@MultipartConfig
public class AddProduct extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            //get all the values from addproductform
            String prodId = request.getParameter("prodId");
            String prodName = request.getParameter("prodName");
            String prodDesc = request.getParameter("prodDesc");
            String prodPriceStr = request.getParameter("prodPrice");
            Double prodPrice = 0.0;
            if (prodPriceStr != null && !prodPriceStr.isEmpty()) {
                try {
                    prodPrice = Double.parseDouble(prodPriceStr);
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }

            Part filePart = request.getPart("prodPic");
            Integer prodQty = Integer.valueOf(request.getParameter("prodQty"));
            String catIdStr = request.getParameter("catId");
            Category catId = new Category(catIdStr);
            byte[] prodPic = null;

            if (filePart != null && filePart.getSize() > 0) {
                try (InputStream picStream = filePart.getInputStream()) {
                    prodPic = toByteArray(picStream);
                }
            }

            String prodStatus = "AVAILABLE";
            HttpSession session = request.getSession();
            //retain values entered if error occurs
            session.setAttribute("prodId", prodId);
            session.setAttribute("prodName", prodName);
            session.setAttribute("prodDesc", prodDesc);
            session.setAttribute("prodPrice", prodPriceStr);
            session.setAttribute("prodQty", prodQty);
            session.setAttribute("catId", catIdStr);

            // form validation
            if (prodId == null || prodId.isEmpty()) {
                session.setAttribute("prodIdError", "Product ID is required.");
            } else if (!validProdId(prodId)) {
                session.setAttribute("prodIdError", "Invalid ID format. Product ID Example: P000");
            } else if (prodIdExists(prodId)) {
                session.setAttribute("prodIdError", "Product ID already exists.");
            }

            if (prodName == null || prodName.isEmpty()) {
                session.setAttribute("prodNameError", "Product Name is required.");
            }
            if (prodDesc == null || prodDesc.isEmpty()) {
                session.setAttribute("prodDescError", "Product Description is required.");
            }
            if (prodPrice <= 0) {
                session.setAttribute("prodPriceError", "Product Price must be greater than zero.");
            } else if (prodPrice == null) {
                session.setAttribute("prodPriceError", "Product Price is required");
            }
            if (prodQty == null) {
                session.setAttribute("prodQtyError", "Product Quantity is required.");
            } else if (prodQty < 0) {
                session.setAttribute("prodQtyError", "Product Quantity must be positive.");
            }
            if (catId == null) {
                session.setAttribute("catIdError", "Category ID is required.");
            }

            //add product into db
            if (session.getAttribute("prodIdError") != null || session.getAttribute("prodNameError") != null
                    || session.getAttribute("prodDescError") != null || session.getAttribute("prodPriceError") != null
                    || session.getAttribute("prodPicError") != null || session.getAttribute("prodQtyError") != null
                    || session.getAttribute("catIdError") != null) {
                request.getRequestDispatcher("Admin/addProductForm.jsp").forward(request, response);
            } else {

                Product product = new Product(prodId, prodName, prodDesc, prodPrice, prodPic, prodQty, catId, prodStatus);
                ProductService productService = new ProductService(em);

                Query query = em.createNamedQuery("Category.findAll");
                List<Category> categoryList = query.getResultList();

                utx.begin();
                boolean success = productService.addProduct(product);
                utx.commit();

                request.setAttribute("categoryList", categoryList);
                session.setAttribute("addSuccess", success);                
                if (success) {
                    response.sendRedirect("ViewProduct");
                    HttpSession msgSession = request.getSession();
                    msgSession.setAttribute("successMessage", "New product added successfully!");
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

    private boolean validProdId(String prodId) {
        Pattern pattern = Pattern.compile("P\\d{3}");
        Matcher matcher = pattern.matcher(prodId);
        return matcher.matches();
    }

    private boolean prodIdExists(String prodId) {
        try {
            ProductService productService = new ProductService(em);
            Product product = productService.getProductById(prodId);
            return product != null;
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
