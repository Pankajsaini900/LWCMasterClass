import { LightningElement, wire } from 'lwc';
import getCaseRecords from '@salesforce/apex/CaseController.getCaseRecords';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class CaseRecordFromApexController extends LightningElement {
    caseList;

    @wire(getCaseRecords) 
    wiredCase({ data, error }) {
        if (data) {
            this.caseList = data;

            
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Cases loaded successfully!',
                    variant: 'success'
                })
            );
        } 
        if (error) {
            let message = 'Unknown error';
            if (Array.isArray(error.body)) {
                message = error.body.map(e => e.message).join(', ');
            } else if (error.body && typeof error.body.message === 'string') {
                message = error.body.message;
            }

            
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error loading cases',
                    message: message,
                    variant: 'error'
                })
            );
        }
    }
}