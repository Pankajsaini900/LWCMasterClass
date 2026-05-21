import { LightningElement, wire } from 'lwc';
import getEmployeeRecords from '@salesforce/apex/EmployeeRecordDataTableController.getEmployeeRecords';

const columns = [
    { label: 'Employee Name', fieldName: 'Employee_Name__c' },

    {
        label: 'Employee Status',
        type: 'statusPill',
        typeAttributes: {
            status: { fieldName: 'Employee_Status__c' },
            statusClass: { fieldName: 'statusClass' }
        }
    },

    { label: 'Salary', fieldName: 'Salary__c', type: 'currency' },
    { label: 'Email', fieldName: 'Email__c', type: 'email' },
    { label: 'Skills', fieldName: 'Skills__c' },
    { label: 'Phone Number', fieldName: 'Phone_Number__c', type: 'phone' },

    {
        label: 'Manager',
        fieldName: 'contactId',
        type: 'url',
        typeAttributes: {
            label: { fieldName: 'contactName' },
            target: '_blank'
        }
    }
];

export default class EmployeeRecordDataTable extends LightningElement {
    columns = columns;
    data;

    @wire(getEmployeeRecords)
    wiredEmployees({ data, error }) {
        if (data) {
            this.data = data.map(record => ({
                ...record,
                contactId: record.Manager__c
                    ? `/lightning/r/Contact/${record.Manager__c}/view`
                    : null,
                contactName: record.Manager__r?.Name || '',
                statusClass: this.getStatusClass(record.Employee_Status__c)
            }));
        } else if (error) {
            console.error(error);
        }
    }

    getStatusClass(status) {
        switch (status) {
            case 'New':
                return 'status-blue';

            case 'In Progress':
                return 'status-teal';

            case 'On Hold':
                return 'status-grey';

            case 'Completed':
                return 'status-green';

            case 'Resigned':
                return 'status-red';

            default:
                return '';
        }
    }

}