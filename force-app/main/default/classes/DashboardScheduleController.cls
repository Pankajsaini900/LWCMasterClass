public with sharing class DashboardScheduleController {
    @AuraEnabled
    public static String scheduleDashboardRefresh(
        String jobName,
        String cronExp,
        String dashboardId,
        String dashboardTitle,
        String dashboardDevName,
        String folderName,
        String scheduleType,
        String daySummary,
        String target,
        String connectedApp
    ) {
        if (String.isBlank(jobName) || String.isBlank(cronExp) || String.isBlank(dashboardId)) {
            throw new AuraHandledException('Missing required parameters.');
        }

        try {
            String safeJobName = buildUniqueJobName(jobName);
            DashboardRefreshJob job = new DashboardRefreshJob(dashboardId);
            String jobId = System.schedule(safeJobName, cronExp, job);

            if (!String.isBlank(dashboardTitle)) {
                Dashboard_Configuration__c config = new Dashboard_Configuration__c(
                    Dashboard_Title__c = dashboardTitle,
                    Dashboard_Developer_Name__c = dashboardDevName,
                    Dashboard_Id__c = dashboardId,
                    Folder__c = folderName,
                    Schedule_Type__c = scheduleType,
                    Started__c = System.now(),
                    Day__c = daySummary,
                    Status__c = 'Scheduled',
                    Cron_Expression__c = cronExp,
                    Job_Id__c = jobId,
                    Target__c = target,
                    Connected_App__c = connectedApp
                );

                try {
                    CronTrigger ct = [SELECT NextFireTime FROM CronTrigger WHERE Id = :jobId LIMIT 1];
                    config.Next_Run__c = ct.NextFireTime;
                } catch (Exception ex) {
                    // If CronTrigger isn't available yet, continue without Next_Run__c.
                }

                insert config;
            }
            return 'Job scheduled successfully with ID: ' + jobId;
        } catch (Exception e) {
            throw new AuraHandledException('Error scheduling job: ' + e.getMessage());
        }
    }

    private static String buildUniqueJobName(String baseName) {
        String ts = String.valueOf(DateTime.now().getTime());
        return baseName + '_' + ts;
    }
}