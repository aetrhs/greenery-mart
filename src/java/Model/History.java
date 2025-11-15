/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import java.io.Serializable;
import java.math.BigDecimal;
import jakarta.persistence.Basic;
import jakarta.persistence.Column;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Entity;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.Table;
import javax.xml.bind.annotation.XmlRootElement;

/**
 *
 * @author User
 */
@Entity
@Table(name = "HISTORY")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "History.findAll", query = "SELECT h FROM History h"),
    @NamedQuery(name = "History.findByOrderId", query = "SELECT h FROM History h WHERE h.historyPK.orderId = :orderId"),
    @NamedQuery(name = "History.findByProdId", query = "SELECT h FROM History h WHERE h.historyPK.prodId = :prodId"),
    @NamedQuery(name = "History.findByQty", query = "SELECT h FROM History h WHERE h.qty = :qty"),
    @NamedQuery(name = "History.findBySubtotal", query = "SELECT h FROM History h WHERE h.subtotal = :subtotal")})
public class History implements Serializable {

    private static final long serialVersionUID = 1L;
    @EmbeddedId
    protected HistoryPK historyPK;
    @Basic(optional = false)
    @Column(name = "QTY")
    private int qty;
    // @Max(value=?)  @Min(value=?)//if you know range of your decimal fields consider using these annotations to enforce field validation
    @Column(name = "SUBTOTAL")
    private Double subtotal;
    @JoinColumn(name = "ORDER_ID", referencedColumnName = "ORDER_ID", insertable = false, updatable = false)
    @ManyToOne(optional = false)
    private Orders orders;
    @JoinColumn(name = "PROD_ID", referencedColumnName = "PROD_ID", insertable = false, updatable = false)
    @ManyToOne(optional = false)
    private Product product;

    public History() {
    }

    public History(HistoryPK historyPK) {
        this.historyPK = historyPK;
    }

    public History(HistoryPK historyPK, int qty) {
        this.historyPK = historyPK;
        this.qty = qty;
    }
    
    public History(HistoryPK historyPK, int qty, Double subtotal) {
        this.historyPK = historyPK;
        this.qty = qty;
        this.subtotal = subtotal;
    }

    public History(String orderId, String prodId) {
        this.historyPK = new HistoryPK(orderId, prodId);
    }

    public HistoryPK getHistoryPK() {
        return historyPK;
    }

    public void setHistoryPK(HistoryPK historyPK) {
        this.historyPK = historyPK;
    }

    public int getQty() {
        return qty;
    }

    public void setQty(int qty) {
        this.qty = qty;
    }

    public Double getSubtotal() {
        return subtotal;
    }

    public void setSubtotal(Double subtotal) {
        this.subtotal = subtotal;
    }

    public Orders getOrders() {
        return orders;
    }

    public void setOrders(Orders orders) {
        this.orders = orders;
    }

    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (historyPK != null ? historyPK.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof History)) {
            return false;
        }
        History other = (History) object;
        if ((this.historyPK == null && other.historyPK != null) || (this.historyPK != null && !this.historyPK.equals(other.historyPK))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "Model.History[ historyPK=" + historyPK + " ]";
    }
    
}
