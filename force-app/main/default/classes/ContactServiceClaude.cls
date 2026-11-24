public with sharing class ContactServiceClaude {

    public class ContactServiceException extends Exception {}

    public static List<Contact> createContactsForAccount(Id accountId, Integer count) {
        if (accountId == null) {
            throw new ContactServiceException('Account Id is required.');
        }
        if (count == null || count < 1 || count > 200) {
            throw new ContactServiceException('Count must be between 1 and 200.');
        }

        List<Contact> contacts = new List<Contact>();
        for (Integer i = 1; i <= count; i++) {
            contacts.add(new Contact(
                FirstName = 'Contact',
                LastName = 'Number ' + i,
                Email = 'contact' + i + '@example.com',
                AccountId = accountId
            ));
        }

        insert contacts;
        return contacts;
    }

    // Inserts what it can and reports how many succeeded and failed.
    public static Map<String, Integer> insertWithPartialSuccess(List<Contact> contacts) {
        Integer successCount = 0;
        Integer failureCount = 0;

        List<Database.SaveResult> results = Database.insert(contacts, false);
        for (Database.SaveResult result : results) {
            if (result.isSuccess()) {
                successCount++;
            } else {
                failureCount++;
            }
        }

        return new Map<String, Integer>{
            'success' => successCount,
            'failure' => failureCount
        };
    }
}
