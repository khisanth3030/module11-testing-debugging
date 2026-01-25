
@isTest
public with sharing class LeadTriggerTest {
    
    
    @isTest
    static void testLeadTrigger_InsertHandleTitleNormalization() {
        // Create test data
        Lead testLead = new Lead();
        testLead.LastName = 'Test Lead';
        testLead.Company = 'Test Company';
        testLead.Title = 'VP';
        
        // Start test with fresh governor limits
        Test.startTest();
        
        // Perform the operation we're testing
        insert testLead;
        
        // End test
        Test.stopTest();
        
        // Query for the updated record
        Lead updatedLead = [SELECT Id, Title FROM Lead WHERE Id = :testLead.Id];
        
        // Assert the expected outcome
        System.assertEquals('Vice President', updatedLead.Title, 
        'Title should be normalized from VP to Vice President');
    }//end of testLeadTrigger_InsertHandleTitleNormalization
    
    @isTest
    static void testTitleNormalization_UnitTest() {
        // Create test data
        Lead testLead = new Lead();
        testLead.LastName = 'Test Lead';
        testLead.Company = 'Test Company';
        testLead.Title = 'VP';
        
        List<Lead> leads = new List<Lead>{testLead};
        
        // Call the handler method directly - unit testing the method
        Test.startTest();
        LeadTriggerHandler.handleTitleNormalization(leads);
        Test.stopTest();
        
        // Assert the result
        System.assertEquals('Vice President', testLead.Title, 
        'Title should be normalized from VP to Vice President');
    }
    
    @isTest
    static void testTitleNormalization_MultipleScenarios() {
        // Create test leads with different titles to test
        List<Lead> testLeads = new List<Lead>{
            new Lead(LastName = 'Test1', Company = 'Test Co', Title = 'VP'),
            new Lead(LastName = 'Test2', Company = 'Test Co', Title = 'MANAGER'),
            new Lead(LastName = 'Test3', Company = 'Test Co', Title = 'Executive'),
            new Lead(LastName = 'Test4', Company = 'Test Co', Title = 'Deputy')
        };
        
        // Insert the leads
        Test.startTest();
        insert testLeads;
        Test.stopTest();
        
        // Query the updated leads
        List<Lead> updatedLeads = [SELECT Id, Title FROM Lead WHERE Id IN :testLeads];
        
        // Assert each case
        Map<String, Lead> leadMap = new Map<String, Lead>();
        for(Lead l : updatedLeads) {
            leadMap.put(l.Title, l);
        }
        
        System.assert(leadMap.containsKey('Vice President'), 'VP should be normalized to Vice President');
        System.assert(leadMap.containsKey('Manager'), 'MANAGER should be normalized to Manager');
        System.assert(leadMap.containsKey('Executive'), 'Executive should remain as Executive');
        System.assert(leadMap.containsKey('Assistant'), 'Deputy should be normalized to Assistant');
    }   //end of testTitleNormalization_MultipleScenarios
    
    @isTest
    static void testLeadTrigger_InsertHandleAutoLeadScoring(){
        
    }//end of testLeadTrigger_InsertHandleAutoLeadScoring
    
    @isTest
    static void testLeadTrigger_InsertHandleLeadAutoConvert(){
        
    }//end of testLeadTrigger_InsertHandleLeadAutoConvert
    
    @isTest
    static void testLeadTrigger_UpdateHandleTitleNormalization(){
        
    }//end of testLeadTrigger_UpdateHandleTitleNormalization
    
    // Test methods can now query this data
    @isTest
    static void testLeadScoring() {
        
    }//end of testLeadScoring
    
    // This will help identify which lines aren't being covered
    @isTest
    static void testWithEmptyList() {
        // Test with an empty list to cover error handling code
        List<Lead> emptyList = new List<Lead>();
        
        Test.startTest();
        LeadTriggerHandler.handleTitleNormalization(emptyList);
        Test.stopTest();
        
        // No assertion needed - we're just ensuring the code doesn't throw an exception
        // and that we've covered the empty list handling code path
    }   //end of testWithEmptyList
    
    @testSetup
    static void makeData() {
        // Create common test data for all test methods
        List<Lead> testLeads = new List<Lead>();
        
        for(Integer i = 0; i < 5; i++) {
            Lead l = new Lead(
            LastName = 'Test ' + i,
            Company = 'Test Company ' + i,
            Phone = i == 0 ? '5551234567' : null,
            Email = i == 1 ? 'test@example.com' : null,
            LeadSource = i == 2 ? 'Web' : null,
            Industry = i == 3 ? 'Technology' : null
            );
            testLeads.add(l);
        }
        
        insert testLeads;
    }
}




