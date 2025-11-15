/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import Model.Cart;
import java.sql.DriverManager;
import java.util.List;

public class CartService {
    
    @PersistenceContext
    private EntityManager em;
    
    public CartService() {

    }

    public CartService(EntityManager em) {
        this.em = em;
    }
    
    @Transactional
    public void createCart(Cart cart) {
        em.persist(cart);
    }
    
    public List<Cart> getCartAll() {
        return em.createNamedQuery("Cart.findAll").getResultList();
    }
    
    public int findCartNumberSequence() {
        List<Cart> list = getCartAll();
        int i = 0;
        for (Cart p : list) {
            i++;
        }
        return i;
    }
    
    public String generateUniqueCartId() {
        String prefix = "CT";
        int sequenceLength = 3;
        String cartId = "";

        int maxSequence = findCartNumberSequence();

        while (true) {
            String numericPart = String.format("%0" + sequenceLength + "d", maxSequence + 1);
            cartId = prefix + numericPart;

            Cart existingCart = em.find(Cart.class, cartId);
            if (existingCart == null) {
                break; 
            }

            maxSequence++;
        }

        return cartId;
    }

    
}
