/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import jakarta.annotation.Resource;
import jakarta.persistence.*;
import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.transaction.UserTransaction;
import Model.CartItemPK;
import Model.CartItemService;

public class DeleteCartProduct extends HttpServlet {

    @PersistenceContext
    private EntityManager em;
    @Resource
    UserTransaction utx;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            String customerEmail = (String) session.getAttribute("custEmail");
            System.out.println("dlt cust email " + customerEmail);
            String prodId = request.getParameter("prodId");
            String cartId = request.getParameter("cartId");
            CartItemPK cartItemPK = new CartItemPK(cartId, prodId);
            System.out.println("cartItemPK =" + cartItemPK);
            CartItemService cis = new CartItemService(em);

            if (cis.getCartItemByPK(cartItemPK) != null) {
                System.out.println("getCartITembPK" + cis.getCartItemByPK(cartItemPK));
                utx.begin();
                boolean success = cis.deleteCartItem(cartItemPK);
                utx.commit();
                System.out.println("success dlt cart");
                session.setAttribute("success", success);
                response.sendRedirect("displayCartItems");
            }else{
                System.out.println("cartITemPK is null");
            }
        } catch (Exception ex) {
            System.out.println("catch error msg");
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
