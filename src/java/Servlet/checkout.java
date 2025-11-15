/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.Customer;
import Model.Cart;
import Model.Checkout;
import Model.Product;
import Model.CartItem;
import Model.Payment;
import jakarta.annotation.Resource;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.transaction.UserTransaction;
import java.util.ArrayList;

/**
 *
 * @author User
 */
public class checkout extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;
    Query query;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            System.out.println("?");
            HttpSession session = request.getSession();
            Checkout checkout = new Checkout(em);
            System.out.println("AAAAAAAAAAAAAAA");
            //Auto assign payment id for this order payment(i dont know why cannot put inside processcheckout)
            //put here can run but process checkout cannot
            String paymentid = checkout.generateUniquePaymentId();
            System.out.println(paymentid);
            session.setAttribute("autoAssignPaymentid", paymentid);
            //Now auto assign order id
            String orderid = checkout.generateUniqueOrderId();
            System.out.println(orderid);
            session.setAttribute("autoAssignOrderid", orderid);
            System.out.println("+++++++++++++++++++++++++++++++");
            Customer custLogin = (Customer) session.getAttribute("customerLogin");
            String custEmail = custLogin.getCustEmail();

            List<Customer> custList;
            //Get Product Details from CartItem and Picture from Product 
            String cartId = "0";
            //Use Cart.findAll to get all data
            List<Cart> cartList = checkout.getAll();

            System.out.println(cartList.toString());
            int i = 0;
            //Use foreach loop to detech which email is correct then get the cartID
            for (Cart cart : cartList) {

                if (cart.getCustEmail().getCustEmail().equals(custEmail)) {
                    cartId = cartList.get(i).getCartId();
                    System.out.println(cartId);
                }
                i++;
            }
            //Find cart item (quantity and subtotal)
            List<CartItem> cartItemList = checkout.findByCartId(cartId);
            System.out.println(cartItemList.toString());
            List<Product> productList = new ArrayList<>();
            for (CartItem c : cartItemList) {
                System.out.println(c.getCartItemPK().getProdId());
                System.out.println(c.getSubtotal());
                //get product name, pic, and price
                Product product = checkout.getProductById(c.getCartItemPK().getProdId());
                productList.add(product);
                System.out.println("1111");
            }

            //ENd of GET PRODUCT DETAILS !!!!!!!!!!!!!!!!!!
            if (custEmail != null && !custEmail.isEmpty()) {
                Customer customer = checkout.getCustomerByEmail(custEmail);
                custList = new ArrayList<>();
                System.out.println("customerrrrrrr");
                if (customer != null) {
                    custList.add(customer);
                    System.out.println("QQQQQQQQQQQQQQ");
                    System.out.println(custList);
                }
            } else {
                custList = null;
            }

            System.out.println(cartItemList.get(0).getSubtotal().toString());

            session.setAttribute("custList", custList);
            System.out.println(custList);
            session.setAttribute("custCart", cartId);
            System.out.println(cartId);
            session.setAttribute("productList", productList);
            System.out.println(productList);
            session.setAttribute("cartItemList", cartItemList);
            System.out.println(cartItemList);

            response.sendRedirect("Customer/checkout.jsp");
        } catch (Exception ex) {
            ex.printStackTrace();
            //response.sendRedirect("Customer/404.jsp"); 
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
