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
import jakarta.persistence.Id;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import javax.xml.bind.annotation.XmlRootElement;
import javax.xml.bind.annotation.XmlTransient;

/**
 *
 * @author User
 */
@Entity
@Table(name = "CUSTOMER")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Customer.findAll", query = "SELECT c FROM Customer c"),
    @NamedQuery(name = "Customer.findByCustEmail", query = "SELECT c FROM Customer c WHERE c.custEmail = :custEmail"),
    @NamedQuery(name = "Customer.findByCustName", query = "SELECT c FROM Customer c WHERE c.custName = :custName"),
    @NamedQuery(name = "Customer.findByCustPw", query = "SELECT c FROM Customer c WHERE c.custPw = :custPw"),
    @NamedQuery(name = "Customer.findByCustPhone", query = "SELECT c FROM Customer c WHERE c.custPhone = :custPhone"),
    @NamedQuery(name = "Customer.findByCustAddress", query = "SELECT c FROM Customer c WHERE c.custAddress = :custAddress"),
    @NamedQuery(name = "Customer.findByStatus", query = "SELECT c FROM Customer c WHERE c.status = :status"),
    @NamedQuery(name = "Customer.findByCustEmailAndCustPw", query = "SELECT c FROM Customer c WHERE c.custEmail = :custEmail AND c.custPw = :custPw AND c.status = :status"),
    @NamedQuery(name = "Customer.customerCount", query = "SELECT COUNT(c) FROM Customer c")
})
public class Customer implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @Column(name = "CUST_EMAIL")
    private String custEmail;
    @Basic(optional = false)
    @Column(name = "CUST_NAME")
    private String custName;
    @Basic(optional = false)
    @Column(name = "CUST_PW")
    private String custPw;
    @Basic(optional = false)
    @Column(name = "CUST_PHONE")
    private String custPhone;
    @Basic(optional = false)
    @Column(name = "CUST_ADDRESS")
    private String custAddress;
    @Basic(optional = false)
    @Column(name = "STATUS")
    private String status;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "custEmail")
    private List<Cart> cartList;

    public Customer() {
    }

    public Customer(String custEmail) {
        this.custEmail = custEmail;
    }
    
    public Customer(String custEmail, String custName, String custPw, String custPhone, String custAddress) {
        this.custEmail = custEmail;
        this.custName = custName;
        this.custPw = custPw;
        this.custPhone = custPhone;
        this.custAddress = custAddress;
    }

    public Customer(String custEmail, String custName, String custPw, String custPhone, String custAddress, String status) {
        this.custEmail = custEmail;
        this.custName = custName;
        this.custPw = custPw;
        this.custPhone = custPhone;
        this.custAddress = custAddress;
        this.status = status;
    }

    public String getCustEmail() {
        return custEmail;
    }

    public void setCustEmail(String custEmail) {
        this.custEmail = custEmail;
    }

    public String getCustName() {
        return custName;
    }

    public void setCustName(String custName) {
        this.custName = custName;
    }

    public String getCustPw() {
        return custPw;
    }

    public void setCustPw(String custPw) {
        this.custPw = custPw;
    }

    public String getCustPhone() {
        return custPhone;
    }

    public void setCustPhone(String custPhone) {
        this.custPhone = custPhone;
    }

    public String getCustAddress() {
        return custAddress;
    }

    public void setCustAddress(String custAddress) {
        this.custAddress = custAddress;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @XmlTransient
    public List<Cart> getCartList() {
        return cartList;
    }

    public void setCartList(List<Cart> cartList) {
        this.cartList = cartList;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (custEmail != null ? custEmail.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Customer)) {
            return false;
        }
        Customer other = (Customer) object;
        if ((this.custEmail == null && other.custEmail != null) || (this.custEmail != null && !this.custEmail.equals(other.custEmail))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "Model.Customer[ custEmail=" + custEmail + " ]";
    }
    
}
