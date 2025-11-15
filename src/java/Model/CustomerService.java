/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import Model.Customer;
import jakarta.transaction.Transactional;
import java.util.List;

public class CustomerService {
    
    @PersistenceContext
    private EntityManager em;
    
    public CustomerService(EntityManager em) {
        this.em = em;
    }

    public boolean createCustomer(Customer customer) {
        em.persist(customer);
        return true;
    }

    public Customer getCustomerByEmail(String custEmail) {
        return em.find(Customer.class, custEmail);
    }
    
//    public Customer getCustomerByEmail(String custEmail) {
//        Customer customer = em.find(Customer.class, custEmail);
//        return customer;
//    }

    public boolean updateCustomer(Customer customer) {
        Customer tempCustomer = getCustomerByEmail(customer.getCustEmail());
        if (tempCustomer != null) {
            tempCustomer.setCustEmail(customer.getCustEmail());
            tempCustomer.setCustName(customer.getCustName());
            tempCustomer.setCustPw(customer.getCustPw());
            tempCustomer.setCustPhone(customer.getCustPhone());
            tempCustomer.setCustAddress(customer.getCustAddress());
            em.merge(tempCustomer);
            return true;
        }
        return false;
    }
    
    @Transactional
    public void updateCustomerDetails(Customer customer) {
        em.merge(customer);
    }

    public boolean deleteCustomer(String custEmail) {
        Customer customer = getCustomerByEmail(custEmail);
        if (customer != null) {
            customer.setStatus("Deleted");
            em.merge(customer);
            return true;
        }
        return false;
    }

    public List<Customer> getAllCustomers() {
        return em.createNamedQuery("Customer.findAll", Customer.class).getResultList();
    }
    
    public boolean checkCustomerEmailExistence(String custEmail) {
        Customer customer = em.find(Customer.class, custEmail);
        return customer != null; // Return true if customer with given ID exists, otherwise false
    }
}
