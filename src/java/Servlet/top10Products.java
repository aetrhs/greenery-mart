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
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class top10Products extends HttpServlet {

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
            HttpSession session = request.getSession();

            String searchorders = request.getParameter("searchorders");
            System.out.println("WHERE YOU GO 222222222222222222");
            String top10 = request.getParameter("top10");
            System.out.println("WHERE YOU GO 44444444444444444444");
            conn = DriverManager.getConnection(host, user, password);
            if (searchorders != null) {
                System.out.println("WHERE YOU GO 333333333333333333333333333");
                String sql = "SELECT * "
                        + "FROM (SELECT p.prod_id, p.prod_name, p.prod_desc, SUM(h.qty) AS total_sold "
                        + "FROM product p "
                        + "INNER JOIN history h ON p.prod_id = h.prod_id "
                        + "INNER JOIN orders o ON o.order_id = h.order_id "
                        + "GROUP BY p.prod_id, p.prod_name, p.prod_desc "
                        + "ORDER BY total_sold DESC "
                        + "FETCH FIRST 10 ROWS ONLY) AS top10 "
                        + "WHERE top10.prod_id LIKE '%" + searchorders + "%' OR top10.prod_name LIKE '%" + searchorders + "%'";
                stmt = conn.prepareStatement(sql);
                resultSet = stmt.executeQuery();
                searchorders = null;
            } else {
                String sql;
                System.out.println("TOP 10 !!!!!!!!!!!!!!!!!!!!!!!!!");
                if ("daily".equals(top10)) {
                    String date = (session.getAttribute("todayDate") != null) ? session.getAttribute("todayDate").toString() : "";
                    System.out.println("INSIDE DAILY???????????");
                    sql = "SELECT p.prod_id, p.prod_name, p.prod_desc,SUM(h.qty) AS total_sold "
                            + "FROM product p "
                            + "INNER JOIN history h ON p.prod_id = h.prod_id "
                            + "INNER JOIN orders o ON o.order_id = h.order_id "
                            + "WHERE o.order_date = ? "
                            + "GROUP BY p.prod_id, p.prod_name, p.prod_desc "
                            + "ORDER BY total_sold DESC "
                            + "FETCH FIRST 10 ROWS ONLY";

                    stmt = conn.prepareStatement(sql);
                    stmt.setString(1, date);
                    resultSet = stmt.executeQuery();

                } else if ("monthly".equals(top10)) {

                    String date = session.getAttribute("yearMonth").toString();
                    System.out.println(date);
                    
                    String[] parts = date.split(" ", 4);

                    String year = parts[0];
                    String yearS = parts[1];
                    String month = parts[2];
                    String monthS = parts[3];

                    sql = "SELECT p.prod_id, p.prod_name, p.prod_desc, SUM(h.qty) AS total_sold "
                            + "FROM product p "
                            + "INNER JOIN history h ON p.prod_id = h.prod_id "
                            + "INNER JOIN orders o ON o.order_id = h.order_id "
                            + "WHERE MONTH(o.order_date) = ? AND YEAR(o.order_date) = ? "
                            + "GROUP BY p.prod_id, p.prod_name, p.prod_desc "
                            + "ORDER BY total_sold DESC "
                            + "FETCH FIRST 10 ROWS ONLY";

                    stmt = conn.prepareStatement(sql);
                    stmt.setString(1, month);
                    stmt.setString(2, year);
                    resultSet = stmt.executeQuery();
                } else if ("yearly".equals(top10)) {

                      String date = session.getAttribute("year").toString();
                    System.out.println(date);

                    String[] parts = date.split(" ", 2);

                    String year = parts[0];
                    String yearS = parts[1];

                    sql = "SELECT p.prod_id, p.prod_name, p.prod_desc, SUM(h.qty) AS total_sold "
                            + "FROM product p "
                            + "INNER JOIN history h ON p.prod_id = h.prod_id "
                            + "INNER JOIN orders o ON o.order_id = h.order_id "
                            + "WHERE YEAR(o.order_date) = ? "
                            + "GROUP BY p.prod_id, p.prod_name, p.prod_desc "
                            + "ORDER BY total_sold DESC "
                            + "FETCH FIRST 10 ROWS ONLY";

                    stmt = conn.prepareStatement(sql);
                    stmt.setString(1, year);
                    resultSet = stmt.executeQuery();
                    
                } else {
                    System.out.println("THIS IS NORMALLLLLLLLL");
                    sql = "SELECT p.prod_id, p.prod_name, p.prod_desc, SUM(h.qty) AS total_sold "
                            + "FROM product p "
                            + "INNER JOIN history h ON p.prod_id = h.prod_id "
                            + "GROUP BY p.prod_id, p.prod_name, p.prod_desc "
                            + "ORDER BY total_sold DESC "
                            + "FETCH FIRST 10 ROWS ONLY";
                    stmt = conn.prepareStatement(sql);
                    resultSet = stmt.executeQuery();
                }

            }

            List<SalesReport> productList = new ArrayList<>();
            while (resultSet.next()) {
                SalesReport top10products = new SalesReport();
                top10products.setProdId(resultSet.getString("prod_id"));
                top10products.setProdName(resultSet.getString("prod_name"));
                top10products.setProdDesc(resultSet.getString("prod_desc"));
                top10products.setTotalItemsSold(resultSet.getInt("total_sold"));
                productList.add(top10products);

            }
            
            session.setAttribute("top10products", productList);

            response.sendRedirect("Admin/top10prod.jsp");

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
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}