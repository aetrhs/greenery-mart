/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import Model.Product;
import jakarta.persistence.Query;
import jakarta.persistence.TypedQuery;
import java.util.*;

public class ProductService {

    @PersistenceContext
    private EntityManager em;

    public ProductService(EntityManager em) {
        this.em = em;
    }

    @Transactional
    public boolean addProduct(Product product) {
        em.persist(product);
        return true;
    }

    public Product getProductById(String prodId) {
        return em.find(Product.class, prodId);
    }

    @Transactional
    public boolean updateProduct(Product product) {
        em.merge(product);
        return true;
    }

    @Transactional
    public boolean deleteProduct(Product product) {
        em.merge(product);
        return true;
    }

    public List<Product> getAllProducts() {
        return em.createNamedQuery("Product.findAll", Product.class).getResultList();
    }
    
    public List<Product> getTop9Products() {
        String jpql = "SELECT p.prodId, p.prodName, p.prodDesc, p.prodPrice, SUM(h.qty) AS totalSold " +
                      "FROM Product p " +
                      "JOIN p.historyList h " +
                      "GROUP BY p.prodId, p.prodName, p.prodDesc, p.prodPrice " +
                      "ORDER BY totalSold DESC";

        TypedQuery<Object[]> query = em.createQuery(jpql, Object[].class);
        query.setMaxResults(9);

        List<Object[]> results = query.getResultList();
        List<Product> top9Products = transformResults(results);

        loadPictures(top9Products);

        return top9Products;
    }

    private List<Product> transformResults(List<Object[]> results) {
        List<Product> top9Products = new ArrayList<>();
        for (Object[] result : results) {
            Product product = new Product();
            product.setProdId((String) result[0]);
            product.setProdName((String) result[1]);
            product.setProdDesc((String) result[2]);
            product.setProdPrice((Double) result[3]);
            top9Products.add(product);
        }
        return top9Products;
    }

    private void loadPictures(List<Product> products) {
        for (Product product : products) {
            Product loadedProduct = em.find(Product.class, product.getProdId());
            byte[] prodPic = loadedProduct.getProdPic();
            product.setProdPic(prodPic);
        }
    }

}
