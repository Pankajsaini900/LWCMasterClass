import { LightningElement, wire } from 'lwc';
import getAccount from '@salesforce/apex/AccountRecordController.getAccount';

export default class CustomDatatable extends LightningElement {

    data = [];

    columns = [
        {
            label: 'Account Name',
            type: 'nameBadgeType',
            typeAttributes: {
                name: { fieldName: 'Name' }
            }
        }
    ];

    @wire(getAccount)
    wiredAccounts({ data }) {
        if (data) {
            this.data = data;
        }
    }
}