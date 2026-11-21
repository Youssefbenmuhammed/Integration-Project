public class SMSModifier {

    public String modifySMS(String smsMessage, String choosedOption){
        
        
        String messageToBeSent = '';
        if(choosedOption == null || smsMessage == null || String.isBlank(choosedOption) || String.isBlank(smsMessage)){
            return messageToBeSent;
        } else if(choosedOption == 'A'){
            messageToBeSent = smsMessage + ' ' + smsMessage; 
            return messageToBeSent;
        } else if(choosedOption == 'B'){
            messageToBeSent = smsMessage.replaceAll(' ', '_');
            return messageToBeSent;
        } else if (choosedOption == 'C'){
            messageToBeSent = smsMessage.replaceAll('[0-9]', '');
            return messageToBeSent;
        } else if(choosedOption == 'D'){
            messageToBeSent = smsMessage.reverse(); 
            return messageToBeSent;
        } else {
            messageToBeSent = 'Invalid choice. Please select A, B, C, or D.';
            return messageToBeSent;
        }
        
    }
}