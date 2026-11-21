public class EmployeePositionDeterminer {

    public String determineEmployeePosition(String name, Decimal salary){
        
        String position = '';
        if(salary == 5000){
            position = 'Manager';
            return name + ' is assigned to the position of ' + position + ' with a salary of $'+ salary + '.';
        } else {
            position = 'Associate';
            return name + ' is assigned to the position of ' + position + ' with a salary of $'+ salary + '.';
        }
    }
}