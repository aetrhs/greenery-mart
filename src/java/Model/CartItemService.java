/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import Model.CartItem;
import Model.CartItemPK;
import java.util.List;

public class CartItemService {

    @PersistenceContext
    private EntityManager em;

    public CartItemService() {

    }

    public CartItemService(EntityManager em) {
        this.em = em;
    }

    @Transactional
    public boolean addCartItem(CartItem cartItem) {
        em.persist(cartItem);
        return true;
    }

    public CartItem getCartItemByPK(CartItemPK cartItemPK) {
        return em.find(CartItem.class, cartItemPK);
    }

    @Transactional
    public boolean updateCartItem(CartItem cartItem) {
        em.merge(cartItem);
        return true;
    }

    @Transactional
    public boolean deleteCartItem(CartItemPK cartItemPK) {
        CartItem cartItem = getCartItemByPK(cartItemPK);
        if (cartItem != null) {
            em.remove(cartItem);
            return true;
        }
        return false;
    }

    public List<CartItem> findByCartId(String id) {
        List<CartItem> cartItemList = em.createNamedQuery("CartItem.findByCartId", CartItem.class)
                .setParameter("cartId", id)
                .getResultList();

        for (CartItem cartItem : cartItemList) {
            if (cartItem.getProduct() != null) {
                String prodid = cartItem.getProduct().toString();
                System.out.println(prodid + ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>");
            } else {
                System.out.println("No product associated with cart item ID: ");
            }
        }

        if (cartItemList.isEmpty()) {
            System.out.println("No cart items found for cart ID: " + id);
        }

        return cartItemList;
    }

    public Product getProductById(String prodId) {
        return em.find(Product.class, prodId);
    }

    public List<Cart> getAll() {
        return em.createNamedQuery("Cart.findAll", Cart.class).getResultList();
    }

}
