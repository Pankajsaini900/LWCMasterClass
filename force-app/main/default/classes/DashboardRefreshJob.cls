public with sharing class DashboardRefreshJob implements Schedulable, Database.AllowsCallouts {

    private String dashboardId;

    public DashboardRefreshJob(String dashboardId) {
        this.dashboardId = dashboardId;
    }

    public void execute(SchedulableContext sc) {
        refreshDashboard(dashboardId);
    }

    private static void refreshDashboard(String dashboardId) {
        Http h = new Http();
        HttpRequest req = new HttpRequest();

        String endpoint = 'callout:Dashboard_Refresh_NC/services/data/v59.0/analytics/dashboards/' + dashboardId;
        req.setEndpoint(endpoint);
        req.setMethod('PUT');
        req.setHeader('Content-Type', 'application/json');
        req.setBody('{"refresh": true}');

        HttpResponse res = h.send(req);
        System.debug('Dashboard refresh status: ' + res.getStatusCode());
        System.debug('Dashboard refresh body: ' + res.getBody());
    }
}