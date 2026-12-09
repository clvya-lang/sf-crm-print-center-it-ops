/**
 * @description Handler class for ITSupportCaseTrigger
 * Enforces data quality and business rules for FedEx Office Retail IT & Print Ops CRM.
 */
public with sharing class ITSupportCaseTriggerHandler {
    public static void validateRecords(List<IT_Support_Case__c> records) {
        for (IT_Support_Case__c rec : records) {
            if (String.isBlank(rec.Name)) {
                rec.Name.addError('Record Name is required for IT_Support_Case__c.');
            }
        }
    }
}
