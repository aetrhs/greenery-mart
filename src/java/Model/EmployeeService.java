/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Model;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import Model.Employee;
import java.util.List;

public class EmployeeService {

    @PersistenceContext
    private EntityManager em;
    
    public EmployeeService(EntityManager em) {
        this.em = em;
    }

    @Transactional
    public void createEmployee(Employee employee) {
        em.persist(employee);
    }

    public Employee getEmployeeById(String empId) {
        return em.find(Employee.class, empId);
    }

    public boolean updateEmployee(Employee employee) {
        Employee tempEmployee = getEmployeeById(employee.getEmpId());
        if (tempEmployee != null) {
            tempEmployee.setEmpId(employee.getEmpId());
            tempEmployee.setEmpName(employee.getEmpName());
            tempEmployee.setEmpEmail(employee.getEmpEmail());
            tempEmployee.setEmpPw(employee.getEmpPw());
            tempEmployee.setEmpPhone(employee.getEmpPhone());
            tempEmployee.setEmpRole(employee.getEmpRole());

            if (employee.getEmpPic() != null && employee.getEmpPic().length > 0) {
                tempEmployee.setEmpPic(employee.getEmpPic());
            }

            em.merge(tempEmployee);
            return true;
        }
        return false;
    }
    
    @Transactional
    public void updateEmployeeDetails(Employee employee) {
        em.merge(employee);
    }

    public boolean deleteEmployee(String empId) {
        Employee employee = getEmployeeById(empId);
        if (employee != null) {
            em.remove(employee);
            return true;
        }
        return false;
    }

    public List<Employee> getAllEmployees() {
        return em.createNamedQuery("Employee.findAll", Employee.class).getResultList();
    }
}