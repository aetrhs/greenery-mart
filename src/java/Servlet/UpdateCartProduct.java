/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import jakarta.annotation.Resource;
import jakarta.persistence.*;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.transaction.UserTransaction;
import Model.CartItem;
import Model.CartItemPK;
import Model.CartItemService;
import Model.Product;
import Model.ProductService;

public class UpdateCartProduct extends HttpServlet {

    @PersistenceContext
    private EntityManager em;
    @Resource
    UserTransaction utx;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            String prodId = request.getParameter("prodId");
            String cartId = (String)session.getAttribute("cartId");
            System.out.println("update cartid==="+cartId);
            int qty = Integer.parseInt(request.getParameter("qty"));
            CartItemPK cartItemPK = new CartItemPK(cartId, prodId);
            System.out.println("update cartItemPK =" + cartItemPK +"and qty="+ qty);
            ProductService ps = new ProductService(em);
            Product product = ps.getProductById(prodId);
            int currentProdQty = product.getProdQty();
            System.out.println("currentProdQty = "+currentProdQty);
            double prodPrice = product.getProdPrice();
            Double subtotal = qty * prodPrice;
            CartItemService cis = new CartItemService(em);
            if (qty <= currentProdQty){
                if (cis.getCartItemByPK(cartItemPK) != null) {
                    CartItem cartItem = new CartItem(cartItemPK,qty,subtotal);
                    utx.begin();
                    boolean success = cis.updateCartItem(cartItem);
                    utx.commit();
                    System.out.println("success update cart");
                    session.setAttribute("success", success);
                    response.sendRedirect("displayCartItems");
                    
                }else{
                    System.out.println("FAIL UPDATE CART");
                }
            }else{
                System.out.println("Qty entered is more than available qty.");
                session.setAttribute("updateError", "true");
                response.sendRedirect("displayCartItems");
            }
            
        } catch (Exception ex) {
            System.out.println("catch error msg");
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
        try{
            HttpSession session = request.getSession();
            String couponCode = request.getParameter("couponCodeInput");
            double totalSubtotal = (double)session.getAttribute("totalSubtotal");
            String actualCode = "greenerymay2024";
           if (couponCode != null && couponCode.equals(actualCode)) {
                System.out.println("code matches - discount applied");
                double discount = totalSubtotal * 0.1;
                totalSubtotal -= discount;
                session.setAttribute("discountedAmount", discount);
                session.setAttribute("discountApplied", true);
                session.setAttribute("gotDiscount","gotDiscount");
            }else{
               session.setAttribute("couponCodeError","Wrong coupon code entered.");
           }

            if(session.getAttribute("discountApplied") != null && (Boolean) session.getAttribute("discountApplied")) {
                session.setAttribute("totalSubtotalDiscounted", totalSubtotal);
            }

        response.sendRedirect("displayCartItems");
        }catch(Exception ex){
            System.out.println("catch error msg in dopost update");
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}