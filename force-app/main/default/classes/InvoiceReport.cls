public class InvoiceReport implements Printable, Exportable {

    String invoiceReport = 'Invoice Report';
    String fileName = 'invoice.csv';
    
    public void printDetails() {
        System.debug(invoiceReport);
    }

    public void exportToCSV() {
        System.debug(fileName);
    }
}