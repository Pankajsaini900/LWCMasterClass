import { LightningElement, wire, track } from 'lwc';
import getAccountData from '@salesforce/apex/styledAccountListController.getAccountData';

export default class StyledAccountList extends LightningElement {
    @track accountList;
    errorMessage;

    @wire(getAccountData) wiredAccounts({ data, error }) {
        if (data) {
            this.accountList = data.map(acc => {
                let cssClass = 'other';
                let iconName = 'standard:account';
                switch (acc.Industry) {
                    case 'Banking':
                        cssClass = 'banking';
                        iconName = 'utility:moneybag'; 
                        break;
                    case 'Technology':
                        cssClass = 'technology';
                        iconName = 'utility:desktop';
                        break;
                    case 'Healthcare':
                        cssClass = 'healthcare';
                        iconName = 'utility:health'; 
                        break;
                }

                return { ...acc, cssClass, iconName };
            });
            this.errorMessage = undefined;
        } else if (error) {
            this.errorMessage = error.body.message;
            this.accountList = undefined;
        }
    }
}