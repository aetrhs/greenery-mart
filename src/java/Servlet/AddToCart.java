/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.Cart;
import jakarta.annotation.Resource;
import jakarta.persistence.*;
import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.transaction.UserTransaction;
import Model.CartItem;
import Model.CartItemPK;
import Model.CartItemService;
import Model.Customer;
import Model.Product;
import Model.ProductService;
import java.util.List;

public class AddToCart extends HttpServlet {

    @PersistenceContext
    private EntityManager em;
    @Resource
    UserTransaction utx;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            CartItemService cis = new CartItemService(em);
            Customer custLogin = (Customer) session.getAttribute("customerLogin");
            String custEmail = custLogin.getCustEmail();
            String cartId = null;
            List<Cart> cartList = cis.getAll();
            int i = 0;
            for (Cart cart : cartList) {
                if (cart.getCustEmail().getCustEmail().equals(custEmail)) {
                    cartId = cartList.get(i).getCartId();
                    System.out.println("cartId = " + cartId);
                }
                i++;
            }
            System.out.println("cartId in add cart =" + cartId);
            String prodId = request.getParameter("prodId");
            int qty = Integer.parseInt(request.getParameter("qty"));
            ProductService ps = new ProductService(em);
            Product product = ps.getProductById(prodId);
            double prodPrice = product.getProdPrice();
            Double subtotal = qty * prodPrice;
            CartItemPK cartItemPK = new CartItemPK(cartId, prodId);
            System.out.println("cartItemPK =" + cartItemPK);

            // Query to check if cart item already exists
            Query query = em.createQuery("SELECT COUNT(c) FROM CartItem c WHERE c.cartItemPK = :cartItemPK");
            query.setParameter("cartItemPK", cartItemPK);
            long count = (long) query.getSingleResult();

            if (count > 0) {
                session.setAttribute("productAlreadyInCart", true);
                response.sendRedirect("displayCartItems");
                return; // exit the method
            }

            // If cartItem doesn't exist, proceed to add it
            CartItem cartItem = new CartItem(cartItemPK, qty, subtotal);
            utx.begin();
            boolean success = cis.addCartItem(cartItem);
            System.out.println("cart add success ");
            utx.commit();

            session.setAttribute("success", success);
            response.sendRedirect("displayCartItems");

        } catch (Exception ex) {
            System.out.println("catch error");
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
