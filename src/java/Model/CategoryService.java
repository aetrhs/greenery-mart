/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import jakarta.transaction.Transactional;
import Model.Category;
import java.util.List;

public class CategoryService {

    @PersistenceContext
    private EntityManager em;

    public CategoryService() {

    }

    public CategoryService(EntityManager em) {
        this.em = em;
    }

    @Transactional
    public boolean addCategory(Category category) {
        em.persist(category);
        return true;
    }

    public Category getCategoryById(String catId) {
        return em.find(Category.class, catId);
    }

    public Category getCategoryByName(String catName) {
        Query query = em.createQuery("SELECT c FROM Category c WHERE c.catName = :catName", Category.class);
        query.setParameter("catName", catName);
        List<Category> results = query.getResultList();
        if (results.isEmpty()) {
            return null;
        } else {
            return results.get(0);
        }
    }

    public List<Category> getCategoryByStatus(String status) {
        return em.createNamedQuery("Category.findByCatStatus", Category.class).setParameter("catStatus", status).getResultList();
    }

    @Transactional
    public boolean updateCategory(Category category) {
        em.merge(category);
        return true;
    }

    @Transactional
    public boolean deleteCategory(Category category) {
        Category categoryToDelete = em.find(Category.class, category.getCatId());

        if (categoryToDelete == null) {
            return false;
        }

        em.createQuery("UPDATE Product p SET p.prodStatus = 'DELETED' WHERE p.catId = :category")
                .setParameter("category", categoryToDelete)
                .executeUpdate();

        categoryToDelete.setCatStatus("DELETED");
        em.merge(categoryToDelete);

        return true;
    }

    public List<Category> getAllCategory() {
        return em.createNamedQuery("Category.findAll", Category.class).getResultList();
    }

}
