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

public class yearlySales extends HttpServlet {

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

            session.getAttribute("year");
           if(session.getAttribute("year") != null){
            
                monthYear = session.getAttribute("year").toString();
                String[] parts = monthYear.split(" ", 2);
                year = parts[0];
                String yearS = parts[1];
           }else{
            Date today = new Date();
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
            String dateToday = dateFormat.format(today);


            String[] parts = dateToday.split("-", 3);


            year = parts[0];
            month = parts[1];
            date = parts[2];
           }
           if (searchorders == null){
            String sql = "SELECT p.prod_id, p.prod_name, p.prod_price, SUM(h.qty) AS total_qty, SUM(h.subtotal) AS total "
                    + "FROM product p "
                    + "INNER JOIN history h ON p.prod_id = h.prod_id "
                    + "INNER JOIN orders o ON h.order_id = o.order_id "
                    + "WHERE YEAR(o.order_date) = ? "
                    + "GROUP BY p.prod_id, p.prod_name, p.prod_price ";

            stmt = conn.prepareStatement(sql);
            stmt.setString(1, year);
            resultSet = stmt.executeQuery();
           }else{
               String sql = "SELECT * FROM(SELECT p.prod_id, p.prod_name, p.prod_price, SUM(h.qty) AS total_qty, SUM(h.subtotal) AS total "
                    + "FROM product p "
                    + "INNER JOIN history h ON p.prod_id = h.prod_id "
                    + "INNER JOIN orders o ON h.order_id = o.order_id "
                    + "WHERE YEAR(o.order_date) = ? "
                    + "GROUP BY p.prod_id, p.prod_name, p.prod_price ) AS yearly "
                    + "WHERE yearly.prod_id LIKE '%" + searchorders + "%' OR yearly.prod_name LIKE '%" + searchorders + "%'";

            stmt = conn.prepareStatement(sql);
            stmt.setString(1, year);
            resultSet = stmt.executeQuery();
            searchorders = null;
           }
            List<SalesReport> yearlySales = new ArrayList<>();
            double yearlyTotalSales = 0;

            while (resultSet.next()) {
                SalesReport yearlyReport = new SalesReport();
                yearlyReport.setProdId(resultSet.getString("prod_id"));
                yearlyReport.setProdName(resultSet.getString("prod_name"));
                yearlyReport.setProdPrice(resultSet.getDouble("prod_price"));
                yearlyReport.setQty(resultSet.getInt("total_qty"));

                double subtotal = resultSet.getDouble("total");
                yearlyReport.setSubtotal(subtotal);
                yearlyTotalSales += subtotal;

                yearlySales.add(yearlyReport);
            }

            session.setAttribute("year", year + " YEAR");
            session.setAttribute("yearlySales", yearlySales);
            session.setAttribute("yearlyTotalSales", yearlyTotalSales);

            response.sendRedirect("Admin/yearlySales.jsp");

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
            String year = request.getParameter("year");
            conn = DriverManager.getConnection(host, user, password);

             String sql = "SELECT p.prod_id, p.prod_name, p.prod_price, SUM(h.qty) AS total_qty, SUM(h.subtotal) AS total "
                    + "FROM product p "
                    + "INNER JOIN history h ON p.prod_id = h.prod_id "
                    + "INNER JOIN orders o ON h.order_id = o.order_id "
                    + "WHERE YEAR(o.order_date) = ? "
                    + "GROUP BY p.prod_id, p.prod_name, p.prod_price ";

            stmt = conn.prepareStatement(sql);
            stmt.setString(1, year);
            resultSet = stmt.executeQuery();

            List<SalesReport> yearlySales = new ArrayList<>();
            double yearlyTotalSales = 0;

            while (resultSet.next()) {
                SalesReport yearlyReport = new SalesReport();
                yearlyReport.setProdId(resultSet.getString("prod_id"));
                yearlyReport.setProdName(resultSet.getString("prod_name"));
                yearlyReport.setProdPrice(resultSet.getDouble("prod_price"));
                yearlyReport.setQty(resultSet.getInt("total_qty"));

                double subtotal = resultSet.getDouble("total");
                yearlyReport.setSubtotal(subtotal);
                yearlyTotalSales += subtotal;

                yearlySales.add(yearlyReport);
            }

            HttpSession session = request.getSession();
           session.setAttribute("year", year + " YEAR");
            session.setAttribute("yearlySales", yearlySales);
            session.setAttribute("yearlyTotalSales", yearlyTotalSales);

            response.sendRedirect("Admin/yearlySales.jsp");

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