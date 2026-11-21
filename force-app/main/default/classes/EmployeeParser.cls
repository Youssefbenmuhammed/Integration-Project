public class EmployeeParser {

    
    
    public String getManagerName(String jsonString){
        Employee employee = (Employee)JSON.deserialize(jsonString, Employee.class);
        return employee.department.manager.managerName;
    }
    
    
    
    
    
    public class Employee{
        public String employeeId;
        public Department department;
    }
    
    public class Department{
        public String deptName;
        public Manager manager;
    }
 
    public class Manager{
        public String managerId;
        public String managerName;
    }
    
       
    
}