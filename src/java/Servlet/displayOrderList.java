/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlet;

import Model.Orders;
import Model.OrdersService;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;

public class displayOrderList extends HttpServlet {

    @PersistenceContext
    EntityManager em;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            OrdersService os = new OrdersService(em);
            HttpSession session = request.getSession();
            String searchQuery = request.getParameter("search-orders");

            String status = request.getParameter("status");
            if (status != null) {
                session.setAttribute("selectedStatus", status);
            }

            List<Orders> ordersList;
            if (searchQuery != null && !searchQuery.isEmpty()) {
                Orders order = os.getOrdersById(searchQuery);
                ordersList = new ArrayList<>();
                if (order != null) {
                    ordersList.add(order);
                }
                
            } else if (status != null && !status.equals("All")) {
                ordersList = os.getOrdersByStatus(status);
            } else {
                ordersList = os.getAllOrders();
            }

            session.setAttribute("ordersList", ordersList);
            response.sendRedirect("Admin/orders.jsp");

        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect("Admin/404.jsp");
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
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
