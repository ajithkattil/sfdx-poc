public with sharing class OrderDiscountService {
    // Bulk-safe: accepts a list, does one query, no SOQL/DML in a loop
    public static void applyVolumeDiscount(List<Opportunity> opps) {
        for (Opportunity o : opps) {
            if (o.Amount != null && o.Amount > 50000) {
                o.Discount__c = 10;
            } else if (o.Amount != null && o.Amount > 20000) {
                o.Discount__c = 5;
            }
        }
    }
}
