/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

/**
 *
 * @author User
 */
public class PaymentMade {

    private String custName;
    private double totalPrice;
    private String paymentDate;
    private String paymentTime;
    private String custEmail;
    private String paymentId;
    private String paymentMethod;
    private String orderId;
    private String deliveryStatus;

    public PaymentMade() {
    }

    public PaymentMade(String custName, double totalPrice, String paymentDate, String paymentTime, String custEmail, String paymentId, String paymentMethod) {
        this.custName = custName;
        this.totalPrice = totalPrice;
        this.paymentDate = paymentDate;
        this.paymentTime = paymentTime;
        this.custEmail = custEmail;
        this.paymentId = paymentId;
        this.paymentMethod = paymentMethod;
    }

    public PaymentMade(String custEmail, String orderId, String paymentDate, String paymentTime, double totalPrice, String deliveryStatus) {
        this.totalPrice = totalPrice;
        this.paymentDate = paymentDate;
        this.paymentTime = paymentTime;
        this.custEmail = custEmail;
        this.orderId = orderId;
        this.deliveryStatus = deliveryStatus;
    }        

    public String getCustName() {
        return custName;
    }

    public void setCustName(String custName) {
        this.custName = custName;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }

    public String getPaymentDate() {
        return paymentDate;
    }

    public void setPaymentDate(String paymentDate) {
        this.paymentDate = paymentDate;
    }

    public String getPaymentTime() {
        return paymentTime;
    }

    public void setPaymentTime(String paymentTime) {
        this.paymentTime = paymentTime;
    }

    public String getCustEmail() {
        return custEmail;
    }

    public void setCustEmail(String custEmail) {
        this.custEmail = custEmail;
    }

    public String getPaymentId() {
        return paymentId;
    }

    public void setPaymentId(String paymentId) {
        this.paymentId = paymentId;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public String getOrderId() {
        return orderId;
    }

    public void setOrderId(String orderId) {
        this.orderId = orderId;
    }

    public String getDeliveryStatus() {
        return deliveryStatus;
    }

    public void setDeliveryStatus(String deliveryStatus) {
        this.deliveryStatus = deliveryStatus;
    }
    
    
}
