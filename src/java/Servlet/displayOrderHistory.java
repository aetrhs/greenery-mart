/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.Customer;
import Model.PaymentMade;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class displayOrderHistory extends HttpServlet {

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
            conn = DriverManager.getConnection(host, user, password);

            HttpSession session = request.getSession();
            Customer loginCustomer = (Customer) session.getAttribute("customerLogin");
            String custEmail = loginCustomer.getCustEmail();

            String sql = "SELECT c.cust_email, o.order_id, o.order_date, o.order_time, pm.total_payment, o.delivery_status "
                    + "FROM customer c JOIN cart ct ON c.cust_email = ct.cust_email "
                    + "JOIN payment pm ON pm.CART_ID = ct.CART_ID "
                    + "JOIN orders o ON o.PAYMENT_ID = pm.PAYMENT_ID "
                    + "WHERE c.cust_email = ?";

            stmt = conn.prepareStatement(sql);
            stmt.setString(1, custEmail);
            resultSet = stmt.executeQuery();

            List<PaymentMade> orderHistoryList = new ArrayList<>();
            while (resultSet.next()) {
                PaymentMade orderHistory = new PaymentMade();
                orderHistory.setCustEmail(resultSet.getString("cust_email"));
                orderHistory.setOrderId(resultSet.getString("order_id"));
                orderHistory.setPaymentDate(resultSet.getString("order_date"));
                orderHistory.setPaymentTime(resultSet.getString("order_time"));
                orderHistory.setTotalPrice(resultSet.getDouble("total_payment"));
                orderHistory.setDeliveryStatus(resultSet.getString("delivery_status"));

                orderHistoryList.add(orderHistory);
            }

            session.setAttribute("orderHistory", orderHistoryList);
            response.sendRedirect("Customer/account.jsp");

        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("Customer/404.jsp");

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
