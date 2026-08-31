@isTest
private class OrderDiscountServiceTest {
    @isTest
    static void testBulkDiscountLogic() {
        Account acct = new Account(Name = 'Test Account');
        insert acct;
 
        List<Opportunity> opps = new List<Opportunity>();
        for (Integer i = 0; i < 200; i++) {
            opps.add(new Opportunity(
                Name = 'Opp ' + i,
                AccountId = acct.Id,
                StageName = 'Prospecting',
                CloseDate = Date.today().addDays(30),
                Amount = (i < 100) ? 60000 : 25000
            ));
        }
 
        Test.startTest();
        OrderDiscountService.applyVolumeDiscount(opps);
        Test.stopTest();
 
        System.assertEquals(10, opps[0].Discount__c, 'Large opps should get 10% discount');
        System.assertEquals(5, opps[150].Discount__c, 'Mid-size opps should get 5% discount');
    }
}
