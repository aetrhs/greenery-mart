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

public class monthlySales extends HttpServlet {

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
            String monthYear;
            String year;
            String month;
            String date;
            String searchorders = request.getParameter("searchorders");
            conn = DriverManager.getConnection(host, user, password);
            HttpSession session = request.getSession();

            session.getAttribute("yearMonth");
            if (session.getAttribute("yearMonth") != null) {
                monthYear = session.getAttribute("yearMonth").toString();
                String[] parts = monthYear.split(" ", 4);

                year = parts[0];
                String yearS = parts[1];
                month = parts[2];
                String monthS = parts[3];

            } else {
                Date today = new Date();
                SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
                monthYear = dateFormat.format(today);

                String[] parts = monthYear.split("-", 3);

                year = parts[0];
                month = parts[1];
                date = parts[2];
            }

            if (searchorders == null) {
                String sql = "SELECT p.prod_id, p.prod_name, p.prod_price, SUM(h.qty) AS total_qty, SUM(h.subtotal) AS total "
                        + "FROM product p "
                        + "INNER JOIN history h ON p.prod_id = h.prod_id "
                        + "INNER JOIN orders o ON h.order_id = o.order_id "
                        + "WHERE MONTH(o.order_date) = ? AND YEAR(o.order_date) = ? "
                        + "GROUP BY p.prod_id, p.prod_name, p.prod_price ";

                stmt = conn.prepareStatement(sql);
                stmt.setString(1, month);
                stmt.setString(2, year);
                resultSet = stmt.executeQuery();
            } else {
                String sql = "SELECT * FROM(SELECT p.prod_id, p.prod_name, p.prod_price, SUM(h.qty) AS total_qty, SUM(h.subtotal) AS total "
                        + "FROM product p "
                        + "INNER JOIN history h ON p.prod_id = h.prod_id "
                        + "INNER JOIN orders o ON h.order_id = o.order_id "
                        + "WHERE MONTH(o.order_date) = ? AND YEAR(o.order_date) = ? "
                        + "GROUP BY p.prod_id, p.prod_name, p.prod_price ) AS monthly "
                        + "WHERE monthly.prod_id LIKE '%" + searchorders + "%' OR monthly.prod_name LIKE '%" + searchorders + "%'";

                stmt = conn.prepareStatement(sql);
                stmt.setString(1, month);
                stmt.setString(2, year);
                resultSet = stmt.executeQuery();
                searchorders = null;
            }
            List<SalesReport> monthlySales = new ArrayList<>();
            double monthlyTotalSales = 0;

            while (resultSet.next()) {
                SalesReport monthlyReport = new SalesReport();
                monthlyReport.setProdId(resultSet.getString("prod_id"));
                monthlyReport.setProdName(resultSet.getString("prod_name"));
                monthlyReport.setProdPrice(resultSet.getDouble("prod_price"));
                monthlyReport.setQty(resultSet.getInt("total_qty"));

                double subtotal = resultSet.getDouble("total");
                monthlyReport.setSubtotal(subtotal);
                monthlyTotalSales += subtotal;

                monthlySales.add(monthlyReport);
            }

            session.setAttribute("yearMonth", year + " YEAR " + month + " MONTH");
            session.setAttribute("monthlySales", monthlySales);
            session.setAttribute("monthlyTotalSales", monthlyTotalSales);

            response.sendRedirect("Admin/monthlySales.jsp");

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
            String date = request.getParameter("month");
            System.out.println(date);

            String[] parts = date.split("-", 2);

            String year = parts[0];
            String month = parts[1];
            conn = DriverManager.getConnection(host, user, password);

            String sql = "SELECT p.prod_id, p.prod_name, p.prod_price, SUM(h.qty) AS total_qty, SUM(h.subtotal) AS total "
                    + "FROM product p "
                    + "INNER JOIN history h ON p.prod_id = h.prod_id "
                    + "INNER JOIN orders o ON h.order_id = o.order_id "
                    + "WHERE MONTH(o.order_date) = ? AND YEAR(o.order_date) = ? "
                    + "GROUP BY p.prod_id, p.prod_name, p.prod_price ";

            stmt = conn.prepareStatement(sql);
            stmt.setString(1, month);
            stmt.setString(2, year);
            resultSet = stmt.executeQuery();

            List<SalesReport> monthlySales = new ArrayList<>();
            double monthlyTotalSales = 0;

            while (resultSet.next()) {
                SalesReport monthlyReport = new SalesReport();
                monthlyReport.setProdId(resultSet.getString("prod_id"));
                monthlyReport.setProdName(resultSet.getString("prod_name"));
                monthlyReport.setProdPrice(resultSet.getDouble("prod_price"));
                monthlyReport.setQty(resultSet.getInt("total_qty"));

                double subtotal = resultSet.getDouble("total");
                monthlyReport.setSubtotal(subtotal);
                monthlyTotalSales += subtotal;

                monthlySales.add(monthlyReport);
            }

            HttpSession session = request.getSession();
            session.setAttribute("yearMonth", year + " YEAR " + month + " MONTH");
            session.setAttribute("monthlySales", monthlySales);
            session.setAttribute("monthlyTotalSales", monthlyTotalSales);

            response.sendRedirect("Admin/monthlySales.jsp");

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
