public class SalaryCalculator {
    
    public Decimal calculateSalary(Integer hoursWorked, Decimal hourlyRate){
        
        if(hoursWorked <= 40){
            Decimal salary = hoursWorked * hourlyRate;
            return salary;
                } else {
                    Decimal normalSalary = 40 * hourlyRate;
                    Decimal overtimeHourlyRate = hourlyRate * 1.5;
                    Decimal overtimePay = (hoursWorked - 40) * overtimeHourlyRate;
                    Decimal totalSalary = normalSalary + overtimePay;
                    return totalSalary;
                }
    }

}