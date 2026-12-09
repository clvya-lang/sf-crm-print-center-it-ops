/**
 * @description Domain trigger for IT_Support_Case__c (FedEx Office Retail IT & Print Ops CRM)
 * Rule: Ensures every IT Support Case is linked to a Store Tech Asset before closure.
 */
trigger ITSupportCaseTrigger on IT_Support_Case__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        ITSupportCaseTriggerHandler.validateRecords(Trigger.new);
    }
}
