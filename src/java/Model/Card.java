/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import java.io.Serializable;
import java.util.Date;
import jakarta.persistence.Basic;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.Table;
import jakarta.persistence.Temporal;
import jakarta.persistence.TemporalType;
import javax.xml.bind.annotation.XmlRootElement;

/**
 *
 * @author User
 */
@Entity
@Table(name = "CARD")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Card.findAll", query = "SELECT c FROM Card c"),
    @NamedQuery(name = "Card.findByCardNo", query = "SELECT c FROM Card c WHERE c.cardNo = :cardNo"),
    @NamedQuery(name = "Card.findByCardType", query = "SELECT c FROM Card c WHERE c.cardType = :cardType"),
    @NamedQuery(name = "Card.findByExpDate", query = "SELECT c FROM Card c WHERE c.expDate = :expDate"),
    @NamedQuery(name = "Card.findByCvv", query = "SELECT c FROM Card c WHERE c.cvv = :cvv")})
public class Card implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @Column(name = "CARD_NO")
    private String cardNo;
    @Basic(optional = false)
    @Column(name = "CARD_TYPE")
    private String cardType;
    @Basic(optional = false)
    @Column(name = "EXP_DATE")
    @Temporal(TemporalType.DATE)
    private Date expDate;
    @Basic(optional = false)
    @Column(name = "CVV")
    private String cvv;
    @JoinColumn(name = "PAYMENT_ID", referencedColumnName = "PAYMENT_ID")
    @ManyToOne(optional = false)
    private Payment paymentId;

    public Card() {
    }

    public Card(String cardNo) {
        this.cardNo = cardNo;
    }

    public Card(String cardNo, String cardType, Date expDate, String cvv) {
        this.cardNo = cardNo;
        this.cardType = cardType;
        this.expDate = expDate;
        this.cvv = cvv;
    }
    
    public Card(String cardNo, Payment paymentId, String cardType, Date expDate, String cvv) {
        this.cardNo = cardNo;
        this.cardType = cardType;
        this.expDate = expDate;
        this.cvv = cvv;
        this.paymentId = paymentId;
    }

    public String getCardNo() {
        return cardNo;
    }

    public void setCardNo(String cardNo) {
        this.cardNo = cardNo;
    }

    public String getCardType() {
        return cardType;
    }

    public void setCardType(String cardType) {
        this.cardType = cardType;
    }

    public Date getExpDate() {
        return expDate;
    }

    public void setExpDate(Date expDate) {
        this.expDate = expDate;
    }

    public String getCvv() {
        return cvv;
    }

    public void setCvv(String cvv) {
        this.cvv = cvv;
    }

    public Payment getPaymentId() {
        return paymentId;
    }

    public void setPaymentId(Payment paymentId) {
        this.paymentId = paymentId;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (cardNo != null ? cardNo.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Card)) {
            return false;
        }
        Card other = (Card) object;
        if ((this.cardNo == null && other.cardNo != null) || (this.cardNo != null && !this.cardNo.equals(other.cardNo))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "Model.Card[ cardNo=" + cardNo + " ]";
    }
    
}
