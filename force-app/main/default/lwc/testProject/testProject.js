import { LightningElement, wire } from 'lwc';

import getContacts from '@salesforce/apex/recordsForLwc.getContacts';

export default class TestProject extends LightningElement {
    isDateDisabled = true; 
    @wire(getContacts) contacts;
    
    handelToggle(event) {
        const isChecked = event.target.checked;
        this.isDateDisabled = !isChecked;
    }
}