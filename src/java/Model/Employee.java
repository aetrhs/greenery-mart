/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import java.io.Serializable;
import jakarta.persistence.Basic;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.NamedQueries;
import jakarta.persistence.NamedQuery;
import jakarta.persistence.Table;
import java.util.Base64;
import javax.xml.bind.annotation.XmlRootElement;

/**
 *
 * @author User
 */
@Entity
@Table(name = "EMPLOYEE")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Employee.findAll", query = "SELECT e FROM Employee e"),
    @NamedQuery(name = "Employee.findByEmpId", query = "SELECT e FROM Employee e WHERE e.empId = :empId"),
    @NamedQuery(name = "Employee.findByEmpName", query = "SELECT e FROM Employee e WHERE e.empName = :empName"),
    @NamedQuery(name = "Employee.findByEmpEmail", query = "SELECT e FROM Employee e WHERE e.empEmail = :empEmail"),
    @NamedQuery(name = "Employee.findByEmpPw", query = "SELECT e FROM Employee e WHERE e.empPw = :empPw"),
    @NamedQuery(name = "Employee.findByEmpPhone", query = "SELECT e FROM Employee e WHERE e.empPhone = :empPhone"),
    @NamedQuery(name = "Employee.findByEmpRole", query = "SELECT e FROM Employee e WHERE e.empRole = :empRole"),
    @NamedQuery(name = "Employee.findByEmpIdAndEmpPw", query = "SELECT e FROM Employee e WHERE e.empId = :empId AND e.empPw = :empPw"),
    @NamedQuery(name = "Employee.employeeCount", query = "SELECT COUNT(e) FROM Employee e")
})
public class Employee implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @Basic(optional = false)
    @Column(name = "EMP_ID")
    private String empId;
    @Basic(optional = false)
    @Column(name = "EMP_NAME")
    private String empName;
    @Basic(optional = false)
    @Column(name = "EMP_EMAIL")
    private String empEmail;
    @Basic(optional = false)
    @Column(name = "EMP_PW")
    private String empPw;
    @Basic(optional = false)
    @Column(name = "EMP_PHONE")
    private String empPhone;
    @Basic(optional = false)
    @Column(name = "EMP_ROLE")
    private String empRole;
    @Column(name = "EMP_PIC")
    private byte[] empPic;

    public Employee() {
    }

    public Employee(String empId) {
        this.empId = empId;
    }

    public Employee(String empId, String empName, String empEmail, String empPw, String empPhone, String empRole) {
        this.empId = empId;
        this.empName = empName;
        this.empEmail = empEmail;
        this.empPw = empPw;
        this.empPhone = empPhone;
        this.empRole = empRole;
    }
    
    public Employee(String empId, String empName, String empEmail, String empPw, String empPhone, String empRole, byte[] empPic) {
        this.empId = empId;
        this.empName = empName;
        this.empEmail = empEmail;
        this.empPw = empPw;
        this.empPhone = empPhone;
        this.empRole = empRole;
        this.empPic = empPic;
    }

    public String getEmpId() {
        return empId;
    }

    public void setEmpId(String empId) {
        this.empId = empId;
    }

    public String getEmpName() {
        return empName;
    }

    public void setEmpName(String empName) {
        this.empName = empName;
    }

    public String getEmpEmail() {
        return empEmail;
    }

    public void setEmpEmail(String empEmail) {
        this.empEmail = empEmail;
    }

    public String getEmpPw() {
        return empPw;
    }

    public void setEmpPw(String empPw) {
        this.empPw = empPw;
    }

    public String getEmpPhone() {
        return empPhone;
    }

    public void setEmpPhone(String empPhone) {
        this.empPhone = empPhone;
    }

    public String getEmpRole() {
        return empRole;
    }

    public void setEmpRole(String empRole) {
        this.empRole = empRole;
    }

    public byte[] getEmpPic() {
        return empPic;
    }

    public void setEmpPic(byte[] empPic) {
        this.empPic = empPic;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (empId != null ? empId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Employee)) {
            return false;
        }
        Employee other = (Employee) object;
        if ((this.empId == null && other.empId != null) || (this.empId != null && !this.empId.equals(other.empId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "Model.Employee[ empId=" + empId + " ]";
    }
    
    public String getEmpPicBase64() {
        if (empPic != null && empPic.length > 0) {
            return Base64.getEncoder().encodeToString(empPic);
        } else {
            return "";
        }
    }
    
}
