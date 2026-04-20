public class ContactAndLeadSearch {
    public static List<List<SObject>> searchContactsAndLeads(String name) {
        // SOSL search in all fields for the given name
        // Only first and last name are returned for Contacts and Leads
        List<List<SObject>> results = [
            FIND :name IN ALL FIELDS
            RETURNING
                Contact(FirstName, LastName),
                Lead(FirstName, LastName)
        ];
        return results;
    }
}