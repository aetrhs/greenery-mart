/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import java.io.*;
import jakarta.persistence.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.util.ArrayList;
import java.util.List;
import Model.Cart;
import Model.CartItem;
import Model.Product;
import Model.CartItemService;
import Model.Customer;

public class displayCartItems extends HttpServlet {
    
    @PersistenceContext
    EntityManager em;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();
            CartItemService cis = new CartItemService(em);
            Customer custLogin = (Customer) session.getAttribute("customerLogin");
            String custEmail = custLogin.getCustEmail();
            System.out.println("display cart - cust email " + custEmail);
            List<Customer> custList;
            String cartId = null;
            List<Cart> cartList = cis.getAll();
            int i=0;
            for(Cart cart : cartList){
                if(cart.getCustEmail().getCustEmail().equals(custEmail)){
                    cartId = cartList.get(i).getCartId();
                    System.out.println("cartId = "+cartId);                    
                }
                i++;
            }
            session.setAttribute("cartId", cartId);
            List<CartItem> cartItemList = cis.findByCartId(cartId);
            System.out.println(cartItemList.toString());
            
            // Calculate total subtotal
            double totalSubtotal = 0.0;
            for (CartItem cartItem : cartItemList) {
                totalSubtotal += cartItem.getSubtotal();
            }
            session.setAttribute("totalSubtotal", totalSubtotal);
            System.out.println("total subtotal="+totalSubtotal);
            
            List<Product> productList = new ArrayList<>();
            for (CartItem c : cartItemList) {
                System.out.println(c.getCartItemPK().getProdId());
                //get product name, pic, and price
                Product product = cis.getProductById(c.getCartItemPK().getProdId());
                productList.add(product);
               
            }
            session.setAttribute("productList", productList);
            session.setAttribute("cartItemList", cartItemList);

            response.sendRedirect("Customer/cart.jsp");
        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("Customer/404.jsp"); 
        }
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
