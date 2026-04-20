public class ContactSearch {
    public static List<Contact> searchForContacts(String lastName , String postalcode){
        return[
            SELECT Id, Name
            FROM Contact
            WHERE LastName = :lastName AND MailingPostalCode = :postalcode
        ];
    }
}