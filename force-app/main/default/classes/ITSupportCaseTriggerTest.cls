@IsTest
private class ITSupportCaseTriggerTest {
    @IsTest
    static void testValidInsert() {
        IT_Support_Case__c rec = new IT_Support_Case__c(Name = 'Test ITSupportCase Record');
        Test.startTest();
        insert rec;
        Test.stopTest();

        IT_Support_Case__c inserted = [SELECT Id, Name FROM IT_Support_Case__c WHERE Id = :rec.Id];
        System.assertEquals('Test ITSupportCase Record', inserted.Name, 'Record should insert cleanly.');
    }
}
