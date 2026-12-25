@isTest
private class InventoryBatchJobTest {
    @isTest
    static void testBatchAndSchedule() {
        HandsMen_Product__c p = new HandsMen_Product__c(
            Name = 'Test Product', Stock_Quantity__c = 5);
        insert p;

        Test.startTest();
        Database.executeBatch(new InventoryBatchJob(), 200);
        Test.stopTest();

        p = [SELECT Stock_Quantity__c FROM HandsMen_Product__c WHERE Id = :p.Id];
        System.assertEquals(55, p.Stock_Quantity__c);
    }

    @isTest
    static void testScheduler() {
        Test.startTest();
        new InventoryBatchJob().execute((SchedulableContext) null);
        Test.stopTest();
    }
}
