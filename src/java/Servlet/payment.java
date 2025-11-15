/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.PaymentMade;
import jakarta.persistence.*;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author User
 */
public class payment extends HttpServlet {

    @PersistenceContext
    EntityManager em;
    
    String host = "jdbc:derby://localhost:1527/GreeneryMart";
    String user = "greenerymart";
    String password = "greenerymart";
    Connection conn;
    PreparedStatement stmt;
    ResultSet resultSet;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String searchorders = request.getParameter("searchorders");
            conn = DriverManager.getConnection(host, user, password);
            if (searchorders != null) {
                String sql = "SELECT c.cust_email, c.cust_name, pm.payment_id, pm.total_payment, o.order_date, o.order_time, pm.payment_method "
                        + "FROM customer c JOIN cart ct ON c.cust_email = ct.cust_email "
                        + "JOIN payment pm ON pm.CART_ID = ct.CART_ID "
                        + "JOIN orders o ON o.PAYMENT_ID = pm.PAYMENT_ID "
                        + "WHERE c.cust_email LIKE '%" + searchorders + "%' OR c.cust_name LIKE '%" + searchorders + "%' OR pm.payment_id LIKE '%" + searchorders + "%' "
                        + "ORDER BY pm.PAYMENT_ID ASC ";
                stmt = conn.prepareStatement(sql);
                resultSet = stmt.executeQuery();

            } else {
                String sql = "SELECT c.cust_email, c.cust_name, pm.payment_id, pm.total_payment, o.order_date, o.order_time, pm.payment_method "
                        + "FROM customer c JOIN cart ct ON c.cust_email = ct.cust_email "
                        + "JOIN payment pm ON pm.CART_ID = ct.CART_ID "
                        + "JOIN orders o ON o.PAYMENT_ID = pm.PAYMENT_ID "
                        + "ORDER BY pm.PAYMENT_ID ASC ";
                
                stmt = conn.prepareStatement(sql);
                resultSet = stmt.executeQuery();
            }
            List<PaymentMade> paymentList = new ArrayList<>();
            while (resultSet.next()) {
                PaymentMade pm = new PaymentMade();
                pm.setCustEmail(resultSet.getString("cust_email"));
                pm.setCustName(resultSet.getString("cust_name"));
                pm.setPaymentId(resultSet.getString("payment_id"));
                pm.setTotalPrice(resultSet.getDouble("total_payment"));
                pm.setPaymentDate(resultSet.getString("order_date"));
                pm.setPaymentTime(resultSet.getString("order_time"));
                pm.setPaymentMethod(resultSet.getString("payment_method"));
                paymentList.add(pm);

            }
            
            HttpSession session = request.getSession();
            session.setAttribute("paymentList", paymentList);
            session.setAttribute("value", searchorders);
            response.sendRedirect("Admin/payment.jsp");

        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("Admin/404.jsp");
        } finally {
            try {
               
                if (resultSet != null) {
                    resultSet.close();
                }
                if (stmt != null) {
                    stmt.close();
                }
                if (conn != null) {
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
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