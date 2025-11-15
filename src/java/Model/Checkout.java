/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import java.io.Serializable;
import java.util.List;
import jakarta.persistence.PersistenceContext;
import jakarta.annotation.Resource;
import jakarta.persistence.EntityManager;
import jakarta.transaction.Transactional;
import jakarta.transaction.UserTransaction;

/**
 *
 * Create (Insert) --> persist()
 *
 * Read --> find(), createQuery() Update --> merge() Delete --> remove()
 *
 * @author User
 */
public class Checkout implements Serializable {

    public Checkout() {
    }

    @PersistenceContext
    EntityManager em;
    @Resource
    UserTransaction utx;

    private String cartId;
    private String totalPrice;
    private String custEmail;
    int i = 0;

    public Checkout(EntityManager em) {
        this.em = em;
    }

    public Customer getCustomerByEmail(String custEmail) {
        return em.find(Customer.class, custEmail);
    }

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

    public List<CartItem> findByCartId(String id) {
        List<CartItem> cartItemList = em.createNamedQuery("CartItem.findByCartId", CartItem.class).setParameter("cartId", id).getResultList();
        return cartItemList;
    }

    public boolean deleteCartItem(String id) {
        List<CartItem> cartItemList = findByCartId(id);
        if (cartItemList != null) {
            em.remove(cartItemList.get(0));
            return true;
        }

        return false;
    }

    public Product getProductById(String prodId) {
        return em.find(Product.class, prodId);
    }

    public List<Cart> getAll() {
        return em.createNamedQuery("Cart.findAll").getResultList();
    }

    public Cart findCartId(String cartid) {
        return em.find(Cart.class, cartid);
    }

    public List<Payment> getPaymentAll() {
        return em.createNamedQuery("Payment.findAll").getResultList();
    }

    public int findPaymentNumberSequence() {
        i = 0;
        System.out.println(i);
        List<Payment> list = getPaymentAll();
        System.out.println(list);
        for (Payment p : list) {
            System.out.println(p.toString());
            i++;
        }
        System.out.println(i);
        return i;
    }

    public String generateUniquePaymentId() {
        String payment = "PM";
        int sequenceLength = 3;
        String paymentid = "";
        System.out.println(findPaymentNumberSequence());
        int maxSequence = findPaymentNumberSequence();

        while (true) {
            String numericPart = String.format("%0" + sequenceLength + "d", maxSequence + 1);
            paymentid = payment + numericPart;

            Payment existingPayment = em.find(Payment.class, paymentid);
            if (existingPayment == null) {
                break;
            }

            maxSequence++;
        }

        maxSequence = 0;
        return paymentid;
    }

    @Transactional
    public boolean addPayment(Payment payment) {
        em.persist(payment);
        return true;
    }

    public List<Orders> getOrdersAll() {
        return em.createNamedQuery("Orders.findAll").getResultList();
    }

    public int findOrdersNumberSequence() {
        List<Orders> list = getOrdersAll();
        i = 0;
        for (Orders p : list) {
            System.out.println(p.toString());
            i++;
        }
        return i;
    }

    public String generateUniqueOrderId() {
        String orders = "O";
        int sequenceLength = 3;
        String orderid = "";

        int maxSequence = findOrdersNumberSequence();

        while (true) {
            String numericPart = String.format("%0" + sequenceLength + "d", maxSequence + 1);
            orderid = orders + numericPart;

            Orders existingOrders = em.find(Orders.class, orderid);
            if (existingOrders == null) {
                break;
            }

            maxSequence++;
        }

        return orderid;
    }

    @Transactional
    public boolean addOrders(Orders orders) {
        em.persist(orders);
        return true;
    }

    public List<Card> getCardAll() {
        return em.createNamedQuery("Card.findAll").getResultList();
    }

    public boolean alreadyInCardTable(String cardNumber) {
        boolean exist = false;
        List<Card> cardList = getCardAll();
        for (Card c : cardList) {
            if (c.getCardNo().equals(cardNumber)) {
                exist = true;
            }
        }
        return exist;
    }

    @Transactional
    public boolean addCard(Card card) {
        em.persist(card);
        return true;
    }

    @Transactional
    public boolean addHistory(History history) {
        em.persist(history);
        return true;
    }
    
    @Transactional
    public boolean updateProduct(Product product) {
        em.merge(product);
        return true;
    }
    
     @Transactional
    public boolean updateCart(Cart cart) {
        em.merge(cart);
        return true;
    }

}
