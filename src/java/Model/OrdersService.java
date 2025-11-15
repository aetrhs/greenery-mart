/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import Model.Orders;
import jakarta.persistence.*;
import jakarta.persistence.PersistenceContext;
import java.util.List;

public class OrdersService {

    @PersistenceContext
    EntityManager em;

    public OrdersService(EntityManager em) {
        this.em = em;
    }

    public Orders getOrdersById(String orderId) {
        Orders orders = em.find(Orders.class, orderId);
        return orders;
    }

    public List<Orders> getOrdersByStatus(String status) {
        return em.createNamedQuery("Orders.findByDeliveryStatus", Orders.class).setParameter("deliveryStatus", status).getResultList();
    }

    public void updateOrdersStatus(Orders orders) {
        em.merge(orders);
    }

    public List<Orders> getAllOrders() {
        return em.createNamedQuery("Orders.findAll", Orders.class).getResultList();
    }
}
