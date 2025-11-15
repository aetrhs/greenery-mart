/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.SalesReport;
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
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class dailySales extends HttpServlet {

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
            String date;
            String searchorders = request.getParameter("searchorders");
            conn = DriverManager.getConnection(host, user, password);
            HttpSession session = request.getSession();
            session.getAttribute("todayDate");
            if (session.getAttribute("todayDate") != null) {
                date = session.getAttribute("todayDate").toString();
            } else {
                Date today = new Date();
                SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
                date = dateFormat.format(today);
            }

            if (searchorders == null) {
                String sql = "SELECT p.prod_id, p.prod_name, p.prod_price, SUM(h.qty) AS total_qty, SUM(h.subtotal) AS total "
                        + "FROM product p "
                        + "INNER JOIN history h ON p.prod_id = h.prod_id "
                        + "INNER JOIN orders o ON h.order_id = o.order_id "
                        + "WHERE o.order_date = ? "
                        + "GROUP BY p.prod_id, p.prod_name, p.prod_price ";

                stmt = conn.prepareStatement(sql);
                stmt.setString(1, date);
                resultSet = stmt.executeQuery();
            } else {
                String sql = "SELECT * FROM(SELECT p.prod_id, p.prod_name, p.prod_price, SUM(h.qty) AS total_qty, SUM(h.subtotal) AS total "
                        + "FROM product p "
                        + "INNER JOIN history h ON p.prod_id = h.prod_id "
                        + "INNER JOIN orders o ON h.order_id = o.order_id "
                        + "WHERE o.order_date = ? "
                        + "GROUP BY p.prod_id, p.prod_name, p.prod_price )AS daily "
                        + "WHERE daily.prod_id LIKE '%" + searchorders + "%' OR daily.prod_name LIKE '%" + searchorders + "%'";

                stmt = conn.prepareStatement(sql);
                stmt.setString(1, date);
                resultSet = stmt.executeQuery();
                searchorders = null;
            }

            List<SalesReport> dailySales = new ArrayList<>();
            double totalSales = 0;

            while (resultSet.next()) {
                SalesReport dailyReport = new SalesReport();
                dailyReport.setProdId(resultSet.getString("prod_id"));
                dailyReport.setProdName(resultSet.getString("prod_name"));
                dailyReport.setProdPrice(resultSet.getDouble("prod_price"));
                dailyReport.setQty(resultSet.getInt("total_qty"));

                double subtotal = resultSet.getDouble("total");
                dailyReport.setSubtotal(subtotal);
                totalSales += subtotal;

                dailySales.add(dailyReport);
            }

            session.setAttribute("todayDate", date);
            session.setAttribute("dailySales", dailySales);
            session.setAttribute("totalSales", totalSales);
            date = null;

            response.sendRedirect("Admin/dailySales.jsp");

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

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String date = request.getParameter("daily");
            conn = DriverManager.getConnection(host, user, password);

            String sql = "SELECT p.prod_id, p.prod_name, p.prod_price, SUM(h.qty) AS total_qty, SUM(h.subtotal) AS total "
                    + "FROM product p "
                    + "INNER JOIN history h ON p.prod_id = h.prod_id "
                    + "INNER JOIN orders o ON h.order_id = o.order_id "
                    + "WHERE o.order_date = ? "
                    + "GROUP BY p.prod_id, p.prod_name, p.prod_price ";

            stmt = conn.prepareStatement(sql);
            stmt.setString(1, date);
            resultSet = stmt.executeQuery();
            List<SalesReport> dailySales = new ArrayList<>();
            double totalSales = 0;

            while (resultSet.next()) {
                SalesReport dailyReport = new SalesReport();
                dailyReport.setProdId(resultSet.getString("prod_id"));
                dailyReport.setProdName(resultSet.getString("prod_name"));
                dailyReport.setProdPrice(resultSet.getDouble("prod_price"));
                dailyReport.setQty(resultSet.getInt("total_qty"));

                double subtotal = resultSet.getDouble("total");
                dailyReport.setSubtotal(subtotal);
                totalSales += subtotal;

                dailySales.add(dailyReport);
            }

            HttpSession session = request.getSession();
            session.setAttribute("todayDate", date);
            session.setAttribute("dailySales", dailySales);
            session.setAttribute("totalSales", totalSales);

            response.sendRedirect("Admin/dailySales.jsp");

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

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
