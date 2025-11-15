/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import Model.Customer;
import Model.Employee;
import Model.Orders;
import Model.Product;
import Model.Category;

public class DashboardService {
    @PersistenceContext
    EntityManager em;

    public DashboardService(EntityManager em) {
        this.em = em;
    }

    public long getCustomerCount() {
        Query query = em.createNamedQuery("Customer.customerCount", Customer.class);
        return (long) query.getSingleResult();
    }

    public long getEmployeeCount() {
        Query query = em.createNamedQuery("Employee.employeeCount", Employee.class);
        return (long) query.getSingleResult();
    }

    public long getOrdersCount() {
        Query query = em.createNamedQuery("Orders.ordersCount", Orders.class);
        return (long) query.getSingleResult();
    }

    public long getProductCount() {
        Query query = em.createNamedQuery("Product.productCount", Product.class);
        return (long) query.getSingleResult();
    }

    public long getCategoryCount() {
        Query query = em.createNamedQuery("Category.categoryCount", Category.class);
        return (long) query.getSingleResult();
    }
}
