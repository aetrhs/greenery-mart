/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.*;
import jakarta.annotation.Resource;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.transaction.UserTransaction;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.*;

public class processCheckout extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;
    Query query;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            Checkout checkout = new Checkout(em);
            HttpSession session = request.getSession();
            //Get productList for later to update CartItem table and History table

            //Get cartid for later to update cartitem table and also create payment
            String custCart = session.getAttribute("custCart").toString();

            //Get customer data //This one is for after click placeholder go to another java file
            String custEmail = request.getParameter("custEmail");
            String custName = request.getParameter("custName");
            String custPw = request.getParameter("custPw");
            String custPhone = request.getParameter("custPhone");
            String custAddress = request.getParameter("custAddress");
            //
            //Get Card data //For update in database
            String paymentMethod = request.getParameter("Payment");
            String cardNumber = request.getParameter("cardNumber");
            String cardType = request.getParameter("cardType");
            String expiryDate = request.getParameter("expiryDate");
            String cvv = request.getParameter("cvv");
            System.out.println("++++++++++++++++++++++++++++++++++++++++++++++++++++++"); 
            String visaMaster = "0";
            if(!cardNumber.isEmpty()){
            if(cardNumber.charAt(0) == '4'){
                visaMaster = "Visa Card";
                session.setAttribute("visaMaster", visaMaster);
            }else{
                visaMaster = "Master Card";
                session.setAttribute("visaMaster", visaMaster);
            }}
            
            session.setAttribute("cardNumber", cardNumber);
            session.setAttribute("cardType", cardType);
            //Get total price for insert in Payment table column total_payment
            String total = session.getAttribute("totalPayment").toString();
            //Function for auto create a unique paymentID
            String paymentid = session.getAttribute("autoAssignPaymentid").toString();
            //Because payment table need Cart calss , so use this to get cart details for classtype
            Cart cart = checkout.findCartId(custCart);
            //Convert String value to BigDecimal
            BigDecimal decimalValue = new BigDecimal(total);
            Payment payment = new Payment(paymentid, cart, paymentMethod, decimalValue);
            utx.begin();
            checkout.addPayment(payment);
            utx.commit();

            //Function for auto create a unique orderid
            String orderid = session.getAttribute("autoAssignOrderid").toString();
            Date today = new Date();
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
            SimpleDateFormat sdf = new SimpleDateFormat("HH:mm:ss");
            // Get the current time
            Date currentTime = new Date();

            Orders order = new Orders(orderid, payment, today, currentTime, "Packaging");
            System.out.println(order.toString());
            utx.begin();
            checkout.addOrders(order);
            utx.commit();

            //Update in customer table when address got different
            List<Customer> custListdb;
            //get customer detail base on PK then check address
            Customer customer = checkout.getCustomerByEmail(custEmail);
            custListdb = new ArrayList<>();
            //if address not same and new address not empty
            if (!custAddress.equals(customer.getCustAddress()) && custAddress != null) {
                Customer updateCustomer = new Customer(custEmail, custName, custPw, custPhone, custAddress, "Active");
                //update in customer table
                utx.begin();
                boolean success = checkout.updateCustomer(updateCustomer);
                utx.commit();
            }

            //When customer choose Card to do payment and check if the card number already exist in Card Table
            boolean existCard = checkout.alreadyInCardTable(cardNumber);
            if (paymentMethod.equals("CARD")) {
                if (existCard != true) {
                    Date date = dateFormat.parse(expiryDate);
                    Card card = new Card(cardNumber, payment, cardType, date, cvv);
                    utx.begin();
                    checkout.addCard(card);
                    utx.commit();
                }

            }

            List<CartItem> cartItemList = (List) session.getAttribute("cartItemList");
            for (CartItem ct : cartItemList) {
                HistoryPK historyPK = new HistoryPK(orderid, ct.getCartItemPK().getProdId());
                History history = new History(historyPK, ct.getQty(), ct.getSubtotal());
                //Add product id into History Table for stored
                utx.begin();
                checkout.addHistory(history);
                utx.commit();
            }

            //Delete data from CartItem base on CartId
            List<CartItem> ctlist = checkout.findByCartId(custCart);
            for (CartItem ctl : ctlist) {
                utx.begin();
                boolean success = checkout.deleteCartItem(custCart);
                utx.commit();
                
                //Update product quantity when order done
                //get product details base on product id
                Product p = checkout.getProductById(ctl.getCartItemPK().getProdId());
                //use product qty minus customer buy's quantity
                int prodQty = p.getProdQty() - ctl.getQty();
                //Put product id and quantity into product let constructorget
                Product updateP = new Product(p.getProdId(),p.getProdName(),p.getProdDesc(),p.getProdPrice(),p.getProdPic(),prodQty,p.getCatId(),p.getProdStatus());
                utx.begin();
                boolean updateProductQty = checkout.updateProduct(updateP);
                utx.commit();
            }
            
            //Update Cart table
            Cart updateC = new Cart(custCart,customer,BigDecimal.valueOf(0.0),BigDecimal.valueOf(0.0));
            utx.begin();
            boolean updateCart = checkout.updateCart(updateC);
            utx.commit();
            System.out.println("done for all");
            
            response.sendRedirect("Customer/orderSuccessful.jsp");
            //Get Product Details and Payment Details
            //response.sendRedirect("Customer/chackout.jsp");
        } catch (Exception ex) {
            ex.printStackTrace();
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
