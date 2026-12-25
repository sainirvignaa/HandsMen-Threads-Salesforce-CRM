@isTest
private class OrderTriggerTest {
    @isTest
    static void testOrderValidationAndBulk() {
        User u = [SELECT Id FROM User WHERE Profile.Name = 'Platform 1' AND IsActive = true LIMIT 1];

        HandsMen_Customer__c cust = new HandsMen_Customer__c(
            Name = 'Test Customer',
            FirstName__c = 'Test',
            LastName__c = 'Customer',
            Email__c = 'test@gmail.com',
            Total_Purchases__c = 1200
        );
        insert cust;

        // Positive Confirmed (> 500)
        HandsMen_Order__c validConfirmed = new HandsMen_Order__c(
            HandsMen_Customer__c = cust.Id,
            Status__c = 'Confirmed',
            Quantity__c = 501,
            Total_Amount__c = 5000
        );
        insert validConfirmed;

        // Positive Pending (> 200) & Rejection (== 0)
        HandsMen_Order__c validPending = new HandsMen_Order__c(
            HandsMen_Customer__c = cust.Id,
            Status__c = 'Pending',
            Quantity__c = 250,
            Total_Amount__c = 2000
        );
        HandsMen_Order__c validRejected = new HandsMen_Order__c(
            HandsMen_Customer__c = cust.Id,
            Status__c = 'Rejection',
            Quantity__c = 0,
            Total_Amount__c = 100
        );
        insert new List<HandsMen_Order__c>{ validPending, validRejected };

        // Negative Confirmed (<= 500)
        try {
            insert new HandsMen_Order__c(
                HandsMen_Customer__c = cust.Id,
                Status__c = 'Confirmed',
                Quantity__c = 500,
                Total_Amount__c = 1000
            );
            System.assert(false, 'Expected error for Confirmed <= 500');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('500'));
        }

        // Negative Pending (<= 200) & Rejection (!= 0)
        try {
            insert new HandsMen_Order__c(
                HandsMen_Customer__c = cust.Id,
                Status__c = 'Pending',
                Quantity__c = 200,
                Total_Amount__c = 1000
            );
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('200'));
        }

        try {
            insert new HandsMen_Order__c(
                HandsMen_Customer__c = cust.Id,
                Status__c = 'Rejection',
                Quantity__c = 5,
                Total_Amount__c = 1000
            );
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('0'));
        }

        // 200-Record Bulk Test using System.runAs
        System.runAs(u) {
            List<HandsMen_Order__c> bulkOrders = new List<HandsMen_Order__c>();
            for (Integer i = 0; i < 200; i++) {
                bulkOrders.add(new HandsMen_Order__c(
                    HandsMen_Customer__c = cust.Id,
                    Status__c = 'Confirmed',
                    Quantity__c = 550,
                    Total_Amount__c = 1000
                ));
            }
            Test.startTest();
            insert bulkOrders;
            Test.stopTest();
            System.assertEquals(203, [SELECT COUNT() FROM HandsMen_Order__c]);
        }
    }
}
