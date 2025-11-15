/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import java.io.Serializable;
import java.util.List;
import jakarta.persistence.Basic;
import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Id;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Persistence;
import jakarta.persistence.Query;
import jakarta.persistence.Table;
import javax.xml.bind.annotation.XmlRootElement;
import javax.xml.bind.annotation.XmlTransient;

/**
 *
 * @author User
 */
@Entity
@Table(name = "CATEGORY")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Category.findAll", query = "SELECT c FROM Category c"),
    @NamedQuery(name = "Category.findByCatId", query = "SELECT c FROM Category c WHERE c.catId = :catId"),
    @NamedQuery(name = "Category.findByCatName", query = "SELECT c FROM Category c WHERE c.catName = :catName"),
    @NamedQuery(name = "Category.findByCatStatus", query = "SELECT c FROM Category c WHERE c.catStatus = :catStatus"),
    @NamedQuery(name = "Category.findProductCountByCatIdAndProdStatus", query = "SELECT COUNT(p) FROM Product p WHERE p.catId = :category AND p.prodStatus = 'AVAILABLE'"),
    @NamedQuery(name = "Category.categoryCount", query = "SELECT COUNT(c) FROM Category c")
})
public class Category implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @Column(name = "CAT_ID")
    private String catId;
    @Basic(optional = false)
    @Column(name = "CAT_NAME")
    private String catName;
    @Basic(optional = false)
    @Column(name = "CAT_STATUS")
    private String catStatus;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "catId")
    private List<Product> productList;

    public Category() {
    }

    public Category(String catId) {
        this.catId = catId;
    }

    public Category(String catId, String catName, String catStatus) {
        this.catId = catId;
        this.catName = catName;
        this.catStatus = catStatus;
    }

    public String getCatId() {
        return catId;
    }

    public void setCatId(String catId) {
        this.catId = catId;
    }

    public String getCatName() {
        return catName;
    }

    public void setCatName(String catName) {
        this.catName = catName;
    }

    public String getCatStatus() {
        return catStatus;
    }

    public void setCatStatus(String catStatus) {
        this.catStatus = catStatus;
    }

    @XmlTransient
    public List<Product> getProductList() {
        return productList;
    }

    public void setProductList(List<Product> productList) {
        this.productList = productList;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (catId != null ? catId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Category)) {
            return false;
        }
        Category other = (Category) object;
        if ((this.catId == null && other.catId != null) || (this.catId != null && !this.catId.equals(other.catId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "Model.Category[ catId=" + catId + " ]";
    }
    
    public static int getTotalProducts(Category category) {
        if (category == null) {
            throw new IllegalArgumentException("Category is null.");
        }

        EntityManagerFactory emf = Persistence.createEntityManagerFactory("GreeneryMartPU");
        EntityManager em = emf.createEntityManager();
        try {
            Query query = em.createNamedQuery("Category.findProductCountByCatIdAndProdStatus");
            query.setParameter("category", category);
            Long count = (Long) query.getSingleResult();
            return count.intValue();
        } finally {
            em.close();
            emf.close();
        }
    }
    
}
