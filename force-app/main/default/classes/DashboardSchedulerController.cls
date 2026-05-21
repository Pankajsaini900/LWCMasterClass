/* Created date: 09-Feb-2026
   Author: Pankaj Saini
   Description: This class is used to get the dashboard scheduler information and schedule the dashboard. */

public with sharing class DashboardSchedulerController {
    public DashboardSchedulerController() {

    }

    @AuraEnabled(cacheable=true)
    public static Map<String,List<SObject>> getDashboardSchadulerInfo() {
        try {
            Map<String,List<SObject>> dashboardSchadulerInfo = new Map<String,List<SObject>>();
            dashboardSchadulerInfo.put('Dashboards', [SELECT Id, DeveloperName, FolderName, Title FROM Dashboard]);
            dashboardSchadulerInfo.put('ConnectedApps', [SELECT Id, Name FROM ConnectedApplication ]);
            dashboardSchadulerInfo.put('ExternalClientApplications', [SELECT Id, DeveloperName, MasterLabel FROM ExternalClientApplication]);
            return dashboardSchadulerInfo;
        } catch (Exception e) {
            throw new AuraHandledException('Error fetching dashboards and connected apps: ' + e.getMessage());
        }
    }

    @AuraEnabled
    public static void scheduleDashboardRefresh(Map<String,Object> schaduleDashboardData) {
        try {
            String dashboardId = (String)schaduleDashboardData.get('dashboardId');
            String connectedAppId = (String)schaduleDashboardData.get('connectedAppId');
            String target = (String)schaduleDashboardData.get('target');
            String cronExpression = (String)schaduleDashboardData.get('cronExpression');
            String jobName = 'Dashboard_' + dashboardId + '_Refresh';



            
        } catch (Exception e) {
            throw new AuraHandledException('Error scheduling dashboard: ' + e.getMessage());
        }
    }

    public static void scheduleDashboardJob(String dashboardId, String connectedAppId, String target, String cronExpression) {
        try {
            
        } catch (Exception e) {
            throw new AuraHandledException('Error scheduling dashboard: ' + e.getMessage());
        }
    }
    
}