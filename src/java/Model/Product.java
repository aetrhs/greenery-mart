/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import java.io.Serializable;
import java.util.Collection;
import jakarta.persistence.*;
import java.util.Base64;
import java.util.List;
import javax.xml.bind.annotation.XmlRootElement;
import javax.xml.bind.annotation.XmlTransient;

/**
 *
 * @author User
 */
@Entity
@Table(name = "PRODUCT")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Product.findAll", query = "SELECT p FROM Product p"),
    @NamedQuery(name = "Product.findByProdId", query = "SELECT p FROM Product p WHERE p.prodId = :prodId"),
    @NamedQuery(name = "Product.findByProdName", query = "SELECT p FROM Product p WHERE p.prodName = :prodName"),
    @NamedQuery(name = "Product.findByProdDesc", query = "SELECT p FROM Product p WHERE p.prodDesc = :prodDesc"),
    @NamedQuery(name = "Product.findByProdPrice", query = "SELECT p FROM Product p WHERE p.prodPrice = :prodPrice"),
    @NamedQuery(name = "Product.findByProdQty", query = "SELECT p FROM Product p WHERE p.prodQty = :prodQty"),
    @NamedQuery(name = "Product.findByProdStatus", query = "SELECT p FROM Product p WHERE p.prodStatus = :prodStatus"),
    @NamedQuery(name = "Product.productCount", query = "SELECT COUNT(p) FROM Product p")
})
public class Product implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @Column(name = "PROD_ID")
    private String prodId;
    @Basic(optional = false)
    @Column(name = "PROD_NAME")
    private String prodName;
    @Column(name = "PROD_DESC")
    private String prodDesc;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Basic(optional = false)
    @Column(name = "PROD_PRICE")
    private double prodPrice;
    @Lob
    @Column(name = "PROD_PIC")
    private byte[] prodPic;
    @Basic(optional = false)
    @Column(name = "PROD_QTY")
    private int prodQty;
    @Basic(optional = false)
    @Column(name = "PROD_STATUS")
    private String prodStatus;
    @JoinColumn(name = "CAT_ID", referencedColumnName = "CAT_ID")
    @ManyToOne(optional = false)
    private Category catId;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "product")
    private List<History> historyList;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "product")
    private Collection<CartItem> cartItemCollection;

    public Product() {
    }

    public Product(String prodId) {
        this.prodId = prodId;
    }

    public Product(String prodId, String prodName, String prodDesc, double prodPrice, byte[] prodPic, int prodQty, Category catId, String prodStatus) {
        this.prodId = prodId;
        this.prodName = prodName;
        this.prodDesc = prodDesc;
        this.prodPrice = prodPrice;
        this.prodPic = prodPic;
        this.prodQty = prodQty;
        this.catId = catId;
        this.prodStatus = prodStatus;
    }
    
    public Product(String prodId, int prodQty) {
        this.prodId = prodId;
        this.prodQty = prodQty;
    }

    public String getProdId() {
        return prodId;
    }

    public void setProdId(String prodId) {
        this.prodId = prodId;
    }

    public String getProdName() {
        return prodName;
    }

    public void setProdName(String prodName) {
        this.prodName = prodName;
    }

    public String getProdDesc() {
        return prodDesc;
    }

    public void setProdDesc(String prodDesc) {
        this.prodDesc = prodDesc;
    }

    public double getProdPrice() {
        return prodPrice;
    }

    public void setProdPrice(double prodPrice) {
        this.prodPrice = prodPrice;
    }

    public byte[] getProdPic() {
        return prodPic;
    }

    public void setProdPic(byte[] prodPic) {
        this.prodPic = prodPic;
    }

    public int getProdQty() {
        return prodQty;
    }

    public void setProdQty(int prodQty) {
        this.prodQty = prodQty;
    }

    public String getProdStatus() {
        return prodStatus;
    }

    public void setProdStatus(String prodStatus) {
        this.prodStatus = prodStatus;
    }

    public Category getCatId() {
        return catId;
    }

    public void setCatId(Category catId) {
        this.catId = catId;
    }

    @XmlTransient
    public Collection<CartItem> getCartItemCollection() {
        return cartItemCollection;
    }

    public void setCartItemCollection(Collection<CartItem> cartItemCollection) {
        this.cartItemCollection = cartItemCollection;
    }

    @XmlTransient
    public List<History> getHistoryList() {
        return historyList;
    }

    public void setHistoryList(List<History> historyList) {
        this.historyList = historyList;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (prodId != null ? prodId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Product)) {
            return false;
        }
        Product other = (Product) object;
        if ((this.prodId == null && other.prodId != null) || (this.prodId != null && !this.prodId.equals(other.prodId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "Model.Product[ prodId=" + prodId + " ]";
    }
    
    public String getProdPicBase64() {
        if (prodPic != null && prodPic.length > 0) {
            return Base64.getEncoder().encodeToString(prodPic);
        } else {
            return "";
        }
    }
    
    public static boolean isProductMatchingSearch(Product product, String search) {
        return product.getProdName().toLowerCase().contains(search);
    }
    
}
