/*
Created Date: 10-Feb-2026
Author: Pankaj Saini
Description: This component is used to schedule the dashboard and show scheduled dashboard.
*/

import { LightningElement, api, track} from 'lwc';
import getDashboardSchadulerInfo from '@salesforce/apex/DashboardSchedulerController.getDashboardSchadulerInfo';

export default class DashboardScheduler extends LightningElement {
    @track dashboardOptions = [];
    @track connectedAppOptions = [];
    @track externalClientApplicationOptions = [];

    @track targetOptions = [
        { label: 'Current User', value: 'CurrentUser' },
        { label: 'Connected App', value: 'ConnectedApp' },
        { label: 'External Client Application', value: 'ExternalClientApplication'}
    ];

    @api selectedDashboard = [
        {
            dashboardId: '',
            dashboardName: '',
            dashboardFolder: '',
            dashboardDeveloperName: '',
            targetOption: '',
            connectedAppId: '',
            externalClientApplicationId: ''
        }
    ];

    connectedCallback() {
        this.loadDashboards();
    }

    loadDashboards() {
        getDashboardSchadulerInfo()
            .then(result => {
                this.dashboardOptions = (result.Dashboards || []).map(dashboard => ({
                    label: dashboard.Title,
                    value: dashboard.Id,
                    folderName: dashboard.FolderName,
                    developerName: dashboard.DeveloperName
                }));
                this.connectedAppOptions = (result.ConnectedApps || []).map(app => ({
                    label: app.Name,
                    value: app.Id
                }));
                this.externalClientApplicationOptions = (result.ExternalClientApplications || []).map(extApp => ({
                    label: extApp.MasterLabel,
                    value: extApp.Id
                }));
            })
            .catch(error => {
                console.error('Error loading dashboards:', error);
            });
    }

    handleOnChange(event) {
        const field = event.target.dataset.target;
        const value = event.detail.value;

        let selectedData = { ...this.selectedDashboard[0] };
        selectedData[field] = value;

        if (field === 'dashboardId') {
            const selectedOption = this.dashboardOptions.find(opt => opt.value === value);
            if (selectedOption) {
                selectedData.dashboardName = selectedOption.label;
                selectedData.dashboardFolder = selectedOption.folderName;
                selectedData.dashboardDeveloperName = selectedOption.developerName;
            }
        }

        this.selectedDashboard = [selectedData];
    }

    handleScheduleDashboard() {
        let selectedRow = { ...this.selectedDashboard[0] };

        if (selectedRow.targetOption === 'ConnectedApp' && !selectedRow.connectedAppId) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error',
                    message: 'Please select a connected app.',
                    variant: 'error'
                })
            );
            return;
        }

        let childCmp = this.template.querySelector('c-dashboard-schedule-modal');
        if (childCmp) {
            childCmp.openForNewSchedule(selectedRow);
        }
    }

    handleScheduledSuccess() {
        this.selectedDashboard = [
            {
                dashboardId: '',
                dashboardName: '',
                dashboardFolder: '',
                dashboardDeveloperName: '',
                targetOption: '',
                connectedAppId: '',
                externalClientApplicationId: ''
            }
        ];
    }

    get isConnectedAppSelected() {
        return this.selectedDashboard[0].targetOption === 'ConnectedApp';
    }

    get isScheduleDisabled() {
        const { dashboardId, targetOption, connectedAppId, externalClientApplicationId } = this.selectedDashboard[0];

        if (!dashboardId || !targetOption) {
            return true;
        }

        if (targetOption === 'ConnectedApp' && !connectedAppId) {
            return true;
        }

        if (targetOption === 'ExternalClientApplication' && !externalClientApplicationId) {
            return true;
        }

        return false;
    }

    get getFolderName() {
        return this.selectedDashboard[0].dashboardFolder;
    }

    get isExternalClientApplicationSelected() {
        return this.selectedDashboard[0].targetOption === 'ExternalClientApplication';
    }
}